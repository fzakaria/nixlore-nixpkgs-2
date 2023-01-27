From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Fri, 27 Jan 2023 04:35:19 +0000
Message-ID: <208446.c1406009603@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1406009603
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's almost working, but xgboost's dependencies aren't getting picked up:
```
➜ nix-build -E "with import /home/nviets/repos/nixpkgs {}; let xgb = xgboost.override{ rSupport = true; doCheck = false;}; in rWrapper.override{ packages = [ xgb ]; }"
/nix/store/j5ax0yca844gmvfslf8556s87zs2w0cr-R-4.2.2-wrapper

➜ ./result/bin/R

R version 4.2.2 (2022-10-31) -- "Innocent and Trusting"
Copyright (C) 2022 The R Foundation for Statistical Computing
Platform: x86_64-pc-linux-gnu (64-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

> library(xgboost)
Error: package or namespace load failed for ‘xgboost’ in loadNamespace(j <- i[[1L]], c(lib.loc, .libPaths()), versionCheck = vI[[j]]):
 there is no package called ‘data.table’
```
What's missing besides the [export for R_LIBS_SITE](https://github.com/nviets/nixpkgs/blob/xgboostR/pkgs/development/libraries/xgboost/default.nix#L84)?

@jbedo
