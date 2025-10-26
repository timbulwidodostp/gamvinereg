# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# D-Vine GAM Copula based Quantile Regression Use gamvinereg With (In) R Software
install.packages("remotes")
remotes::install_github("jobstdavid/gamvinereg")
library("gamvinereg")
gamvinereg = read.csv("https://raw.githubusercontent.com/timbulwidodostp/gamvinereg/main/gamvinereg/gamvinereg.csv",sep = ";")
# Estimation D-Vine GAM Copula based Quantile Regression Use gamvinereg With (In) R Software
gen.trun(par = 0, family = "NO", type = "left")
gen.cens(family = "NO", type = "left")
gen.Family(family = "NO", type = "log")
margins <- list(list(list(family = NO(), mu.formula = obs ~ sin1 + cos1, sigma.formula = ~ sin1 + cos1)), list(list(family = NO(),
mu.formula = t2m_mean ~ sin1 + cos1, sigma.formula = ~ sin1 + cos1)), list(list(family = logNO(), mu.formula = t2m_sd ~ sin1 + cos1,
sigma.formula = ~ sin1 + cos1), list(family = NOtr(), mu.formula = t2m_sd ~ sin1 + cos1, sigma.formula = ~ sin1 + cos1), list(family = NOlc(),
mu.formula = Surv(t2m_sd, t2m_sd > 0, type = "left") ~ sin1 + cos1, sigma.formula = ~ sin1 + cos1)))
gamvinereg <- gamvinereg(formula = obs ~ t2m_mean + t2m_sd, data = gamvinereg, control = gam_control(formula = ~ sin1 + cos1), margins = margins)
gamvinereg
summary(gamvinereg)
# D-Vine GAM Copula based Quantile Regression Use gamvinereg With (In) R Software
# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# Finished