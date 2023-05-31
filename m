From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.XLConnect
Date: Wed, 31 May 2023 23:58:15 +0000
Message-ID: <235297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235297
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```nix
{pkgs, ...}: {
  environment = {
    systemPackages = with pkgs; let
      list-packages = with rPackages; [
        XLConnect
        # ... other R pkgs
      ];
      rstudio-with-packages =
      (
        rstudioWrapper.override {
          packages = list-packages;
        }
      );
    in [
      rstudio-with-packages
    ];
  };
}

```
### Build log
```
building '/nix/store/1qvhasanqyi0va4acd93safjcivgcryh-r-XLConnect-1.0.7.drv'...
unpacking sources
unpacking source archive /nix/store/36xs61rybnnqiw432m4gkb9zs625cfvh-XLConnect_1.0.7.tar.gz
source root is XLConnect
setting SOURCE_DATE_EPOCH to timestamp 1674567616 of file XLConnect/MD5
patching sources
configuring
building
running tests
installing
* installing *source* package 'XLConnect' ...
** package 'XLConnect' successfully unpacked and MD5 sums checked
** using staged installation
** R
** data
*** moving datasets to lazyload DB
** demo
** inst
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
*** copying figures
** building package indices
** installing vignettes
** testing if installed package can be loaded from temporary location
Error: package or namespace load failed for 'XLConnect':
 .onLoad failed in loadNamespace() for 'XLConnect', details:
  call: system2("java", c("-version"), stdout = TRUE, stderr = TRUE)
  error: error in running command
Error: loading failed
Execution halted
ERROR: loading failed
* removing '/nix/store/vsgynszs7bxl3vw7f7v52iylz7yhz2yg-r-XLConnect-1.0.7/library/XLConnect'
error: builder for '/nix/store/1qvhasanqyi0va4acd93safjcivgcryh-r-XLConnect-1.0.7.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/hxpy9b2353mgn739kvzdnhdbwy0a40vf-R-4.2.3-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fh106wwsqz6hydmhq0qr7z7bhkncpkza-RStudio-2022.07.1+554-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/blm5kkhj3v7h3m3nb1vfr0gxy68x1z1w-R-4.2.3-wrapper_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yzmmhpr0vsi6ndqg70c3dxzld7m5v3kq-man-paths.drv' failed to build
building '/nix/store/p522p286s28090qp9l3aa1zddsch17vj-set-environment.drv'...
building '/nix/store/rivgi5v35fx9zgykdrplzdy4axi36jkd-stage-1-init.sh.drv'...
error: 1 dependencies of derivation '/nix/store/ilf294dn1cc65angvfwr0hng4rr5qg0b-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/srawvakyn74dipxzp93kgbirmiznwb0c-nixos-system-nixos-23.05.419.3a70dd92993.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4, NixOS, 23.05 (Stoat), 23.05beta186.551a52bfdd0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235297
