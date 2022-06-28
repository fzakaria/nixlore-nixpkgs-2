From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Tue, 28 Jun 2022 04:24:16 +0000
Message-ID: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!--
@jtojnar You "recently" touched mysql-workbench. Do you have a suggestion how to fix it?
```
$ nix-build -A mysql-workbench
error: attribute 'dev' missing

       at pkgs/development/libraries/gdal/default.nix:89:28:

           88|     "-DGEOTIFF_LIBRARY_RELEASE=${libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
           89|     "-DMYSQL_INCLUDE_DIR=${libmysqlclient.dev}/include/mysql"
             |                            ^
           90|     "-DMYSQL_LIBRARY=${libmysqlclient}/lib/mysql/libmysqlclient${stdenv.hostPlatform.extensions.sharedLibrary}"
```
The relevant code is in `pkgs/top-level/all-packages.nix`:
```
mysql-workbench = callPackage ../applications/misc/mysql-workbench (let mysql = mysql57; in {
  gdal = gdal.override {
    libmysqlclient = mysql // {
      lib = { dev = mysql; }
    ;}
  ;};
  mysql = mysql;
  pcre = pcre-cpp;
  jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
});
```
-->
###### Description of changes
https://github.com/OSGeo/gdal/blob/v3.5.1/NEWS.md

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179406
base-commit: 1ec96f776b2c5a5789005ecc6afedcb4b30e8fef
