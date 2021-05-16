From: "jwnki" <jwnki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R package pkgbuild crashes with *** buffer overflow detected ***
Date: Sun, 16 May 2021 08:28:46 +0000
Message-ID: <123209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123209
X-GitHub-Login: jwnki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This is a known issue which was noticed first by [rstan users](https://discourse.mc-stan.org/t/rstan-on-nixos/17048).
It seems that when `$R_LIBS_SITE` is too long calling `pkgbuild::check_build_tools(debug = TRUE)` results in: 

```
> pkgbuild::check_build_tools(debug = TRUE)
Trying to compile a simple C file
Running /nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/bin/R CMD \
  SHLIB foo.c
*** buffer overflow detected ***: terminated
/nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/bin/SHLIB: line 4:  5891 Done                    echo 'tools:::.SHLIB()'
      5892 Aborted                 (core dumped) | R_DEFAULT_PACKAGES=NULL "${R_HOME}/bin/R" --no-restore --no-echo --no-site-file --no-init-file --args $@
Error: Could not find tools necessary to compile a package
Call `pkgbuild::check_build_tools(debug = TRUE)` to diagnose the problem.

```
`pkgbuild` maintainer(s) [are aware of the issue](https://github.com/r-lib/pkgbuild/issues/101) but seem to think it should be dealt with by nixpkgs. (I don't know, I couldn't find any specification concerning the length of `$R_LIBS_SITE` but it's probably fair to assume that it can't be arbitrarily long).

I am interested in this because of the `brms` package which depends on `rstan`. Until now the solution proposed by mollermara [here](https://discourse.mc-stan.org/t/rstan-on-nixos/17048/12) worked but it does not work on unstable. I believe this is because the `brms` from unstable populates `$R_LIBS_SITE` with around 160 paths. This is also the easiest way to reproduce the bug.

This doesn't affect RStudio.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p 'rWrapper.override{ packages = [ rPackages.brms ]; }' --pure -I nixpkgs=channel:nixpkgs-unstable`
2. `Rscript -e 'pkgbuild::check_build_tools(debug = TRUE)'`


**Expected behavior**
Running  `Rscript -e 'pkgbuild::check_build_tools(debug = TRUE)'` should return:
```
Trying to compile a simple C file
Running /nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/bin/R CMD \
  SHLIB foo.c
/nix/store/zzvq5qwlm2xikawfqxb0q8gl2bw391a9-gcc-wrapper-10.2.0/bin/cc -I"/nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/include" -DNDEBUG      -fpic  -g -O2  -c foo.c -o foo.o
/nix/store/zzvq5qwlm2xikawfqxb0q8gl2bw391a9-gcc-wrapper-10.2.0/bin/cc -shared -L/nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/lib -o foo.so foo.o -L/nix/store/sbchp611dkfbfcrgbm2wh7hinrk4yy2w-R-4.0.4/lib/R/lib -lR

Your system is ready to build packages!
```

**Notify maintainers**
rWrapper maintainers: @peti @timokau @omasanori @7c6f434c @collares 

**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m"                                        
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4038.d90df566caf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4038.d90df566caf"`
 - channels(jas): `"nixpkgs-unstable-21.05pre289180.1cdf5f44364"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
  - rWrapper
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123209
