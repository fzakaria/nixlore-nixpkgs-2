From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 78 fonts: Fix build after #173430 changed postFetch semantics
Date: Mon, 16 Jan 2023 23:04:12 +0000
Message-ID: <211158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211158
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rebased version of https://github.com/NixOS/nixpkgs/pull/193478 with comments inserted
thank you @chkno

###### Description of changes
description from https://github.com/NixOS/nixpkgs/pull/193478
#173430 changed the semantics of fetchzip's postFetch, making it extend rather than replace the default postFetch logic.  This broke many packages, but the automatic checks failed to alert about this because they didn't try to rebuild anything because the output hashes had not changed.

This change fixes 78 fonts -- Free fonts that use fetchzip to fetch a zip file and are not otherwise broken (eg: 404).  There are other packages that still need similar treatment.

I confirmed that all of these fonts are broken before this change and fixed after this change.

This change mechanically restores the previous behaviour.  No hashes are changed.

Example of a build failure before this change (to reproduce more easily, choose a packge not already in your Nix store and build with `--option substituters ""`):
```
$ nix-build --option substituters "" . -A inter
this derivation will be built:
  /nix/store/a5glk1jsmpdphrsiw1kvq0jk4x5pdxds-inter-3.19.drv
building '/nix/store/a5glk1jsmpdphrsiw1kvq0jk4x5pdxds-inter-3.19.drv'...

trying https://github.com/rsms/inter/releases/download/v3.19/Inter-3.19.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 21.1M  100 21.1M    0     0  8812k      0  0:00:02  0:00:02 --:--:-- 10.1M
unpacking source archive /build/Inter-3.19.zip
error: zip file must contain a single file or directory.
hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
error: builder for '/nix/store/a5glk1jsmpdphrsiw1kvq0jk4x5pdxds-inter-3.19.drv' failed with exit code 1;
       last 9 log lines:
       >
       > trying https://github.com/rsms/inter/releases/download/v3.19/Inter-3.19.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > 100 21.1M  100 21.1M    0     0  8812k      0  0:00:02  0:00:02 --:--:-- 10.1M
       > unpacking source archive /build/Inter-3.19.zip
       > error: zip file must contain a single file or directory.
       > hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
       For full logs, run 'nix log /nix/store/a5glk1jsmpdphrsiw1kvq0jk4x5pdxds-inter-3.19.drv'.
```
This package building successfully after this change:
```
$ nix-build --option substituters "" . -A inter
this derivation will be built:
  /nix/store/caqs123fp3bw9pf69as09wrq4810kc16-inter-3.19.drv
building '/nix/store/caqs123fp3bw9pf69as09wrq4810kc16-inter-3.19.drv'...

trying https://github.com/rsms/inter/releases/download/v3.19/Inter-3.19.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 21.1M  100 21.1M    0     0  10.3M      0  0:00:02  0:00:02 --:--:-- 11.1M
Archive:  /build/file
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Bold.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Regular.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-SemiBoldItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Thin.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Light.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-ExtraLightItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Medium.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-SemiBold.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-BlackItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-MediumItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Black.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-Italic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-ExtraBold.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-ThinItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-ExtraLight.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-ExtraBoldItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-BoldItalic.otf
  inflating: /nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19/share/fonts/opentype/Inter-LightItalic.otf
/nix/store/yl1mzbsz49pha0ngx9xgvrirjp9h56c9-inter-3.19
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/211158
base-commit: ea27fb07efe68cb426593a4d7c2efe469621021d
