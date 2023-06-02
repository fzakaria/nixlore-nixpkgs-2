From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.redux (hiredis was not found)
Date: Fri, 02 Jun 2023 10:37:30 +0000
Message-ID: <235562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235562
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
        redux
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
* installing *source* package 'redux' ...
** package 'redux' successfully unpacked and MD5 sums checked
** using staged installation
Using PKG_CFLAGS=-I/usr/include/hiredis
Using PKG_LIBS=-lhiredis
------------------------- ANTICONF ERROR ---------------------------
Configuration failed because hiredis was not found. Try installing:
 * deb: libhiredis-dev (Debian, Ubuntu, etc)
 * rpm: hiredis-devel (Fedora, EPEL)
 * brew: hiredis (OSX)
If hiredis is already installed, check that 'pkg-config' is in your
PATH and PKG_CONFIG_PATH contains a hiredis.pc file. If pkg-config
is unavailable you can set INCLUDE_DIR and LIB_DIR manually via:
R CMD INSTALL --configure-vars='INCLUDE_DIR=... LIB_DIR=...'
--------------------------------------------------------------------
ERROR: configuration failed for package 'redux'
* removing '/nix/store/a3i4wcncrmmg4aig16fvqgk687la28ym-r-redux-1.1.3/library/redux'
error: builder for '/nix/store/c3ryvld0qlfhzrw6gmhm1l5b8b8cz4sg-r-redux-1.1.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/bd28z4k9r257bzr6p638wv30c6a2ni40-R-4.2.3-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6kzzcgj67kamqk90azzgqgyjdc14y1z3-RStudio-2022.07.1+554-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sqnvcx5cczw8qgd22zq44v9q1mwhdxgf-R-4.2.3-wrapper_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/581hx1hvfvsi68ab948p7rpmiqgc8f7a-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p15l137v17ng9ain44irvzjkxi9mb3iv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y7ms05rjmp49awl9mfs66g0bbxs8rzcq-nixos-system-nixos-23.05.419.3a70dd92993.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

  - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.419.3a70dd92993`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235562
