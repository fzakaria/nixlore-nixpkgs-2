From: "e-minguez" <e-minguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xorriso
Date: Thu, 15 Jun 2023 10:19:30 +0000
Message-ID: <237901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237901
X-GitHub-Login: e-minguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Try to install `xorriso` on OSX 13.4 (via fleek)

### Build log

```
❯ fleek search xorriso
 [*]  Search the package repository
 [✓]  Reading package cache
 [i]  Exact Matches
Package | Version | Description
xorriso | 1.5.6   | ISO 9660 Rock Ridge file system manipulator

 [i]  Try `fleek add xorriso` to install xorriso
 [✓]  Operation completed successfully

❯ fleek add --apply xorriso
 [*]  Add a new package to your configuration
 [i]  Found exact match for xorriso
 [i]  exact hits 1
 [i]  possible matches 1
 [i]  Adding package xorriso
 [✓]  Writing configuration files
 [i]  Applying configuration
 [i]  Applying configuration
error: builder for '/nix/store/v2pdyxfralml0mnzgly1mdp7phj24xlx-xorriso-1.5.6.drv' failed with exit code 2;
       last 10 log lines:
       > ssize_t rrip_calc_len(Ecma119Image *t, Ecma119Node *n, int type, size_t space,
       > ^~~~~~~
       > size_t
       > /nix/store/s90lrx3nrrsi711pia76c4x5rh3agww7-libSystem-11.0.0/include/sys/_types/_size_t.h:31:32: note: 'size_t' declared here
       > typedef __darwin_size_t        size_t;
       >                                ^
       > 1 error generated.
       > make[1]: *** [Makefile:1987: libisofs/xorriso_xorriso-fs_image.o] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-xorriso-1.5.6.drv-0/xorriso-1.5.6'
       > make: *** [Makefile:853: all] Error 2
       For full logs, run 'nix log /nix/store/v2pdyxfralml0mnzgly1mdp7phj24xlx-xorriso-1.5.6.drv'.
error: 1 dependencies of derivation '/nix/store/hjwhkbz3niny2bvqiiwx6bsmhh9qmssm-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vadz5vn656plzdfk20gvg7nngxc3iacl-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pl9gry3r875hwc7sr3zg1n5yyyzyfmdq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j24l8bap2dih39d7f1zkff9li2y6nsi2-home-manager-generation.drv' failed to build
  ERROR
  ERROR   Error: exit status 1
  ERROR
  ERROR
  ERROR   Error:
  ERROR
  ERROR   There was an internal error. Run with FLEEK_DEBUG=1 for a detailed error message, and consider reporting it at https://github.com/ublue-os/fleek/issues
```

### Additional context

I'm not using nix vanilla but fleek

### Notify maintainers

@wegank

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/fqjg9y9pwh9cg2izs76kkv0wwwpsqp1v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237901
