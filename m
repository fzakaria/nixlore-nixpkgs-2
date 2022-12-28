From: "CGenie" <CGenie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need help with `rstudioWrapper` and `sf`
Date: Wed, 28 Dec 2022 07:52:45 +0000
Message-ID: <208070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208070
X-GitHub-Login: CGenie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have the following `default.nix` file:
```nix
with (import <nixpkgs> {});
let
  buildInputsEnv = [
    arpack
    libglvnd
    mesa.drivers
    postgresql
    gdal
    geos
    proj
    sqlite
  ];

  rPackagesEnv = [
    rPackages.class
    rPackages.ggplot2
    rPackages.KernSmooth
    rPackages.knitr
    rPackages.RPostgreSQL
    rPackages.s2
    rPackages.sf
    rPackages.units
  ];

  rEnv =
    pkgs.rWrapper.override {
      packages = rPackagesEnv ++ buildInputsEnv;
    };

  rstudioEnv =
    pkgs.rstudioWrapper.override {
      packages = rPackagesEnv ++ buildInputsEnv;
    };
in
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv {
    name = name;
    paths = buildInputs;
  };
  buildInputs = ([
    rEnv
    rstudioEnv
    #R
    #rstudio
  ] ++ buildInputsEnv);
}

```
Basically it creates environments for `rWrapper` and `rstudioWrapper`. However the R interpreters behave differently.

When I start `R` and type `library("sf")` I'm getting
```
Linking to GEOS 3.11.1, GDAL 3.6.1, PROJ 9.1.1; sf_use_s2() is TRUE
```
However when running `rstudio` and running the above I have
```
Error: package or namespace load failed for 'sf' in dyn.load(file, DLLpath = DLLpath, ...):
 unable to load shared object '/nix/store/vhjmjbhqqd749f664bny48bfl89bdb1v-r-sf-1.0-9/library/sf/libs/sf.so':
  libarpack.so.2: cannot open shared object file: No such file or directory
```
What could be the issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208070
