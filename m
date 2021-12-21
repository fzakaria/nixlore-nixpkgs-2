From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] freeimage: unstable-2020-07-04 -> unstable-2021-11-01
Date: Tue, 21 Dec 2021 15:57:45 +0000
Message-ID: <151592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151592
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

FreeImage has been updated. LibRaw also needed to be updated, since FreeImage depends on a commit from 2021-10-26.

In addition, many security vulnerabilities have been fixed:
```
drolon (41):
      improved Targa plugin against malicious images
      FreeImage now uses LibWebP 1.2.0 (GIT patch 2021-03-14)
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-04-02)
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-04-02)
      remove .vs directory
      removed the 32-bit build option from the MSVC build options
      removed the 32-bit build option from the MSVC build options
      What's new
      FreeImage now uses LibTIFF 4.1.0 (GIT patch 2021-03-10)
      FreeImage now uses LibTIFF 4.1.0 (GIT patch 2021-03-10)
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-04-02)
      FreeImage now uses LibTIFF 4.1.0 (GIT patch 2021-03-10)
      updated Linux makefile
      What's new
      improved PCX plugin against malicious images
      improved PNM plugin against malicious images
      improved J2K plugin against malicious images
      improved DDS plugin against malicious images
      improved TIFF plugin against malicious images
      FreeImage now uses LibWebP 1.2.0 (GIT patch 2021-07-14)
      FreeImage now uses LibTIFF 4.3.0 (GIT patch 2021-07-09)
      FreeImage now uses LibJXR 1.2 (fixed FreeImage version)
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-06-02)
      improved error handler
      git-svn-id: svn://svn.code.sf.net/p/freeimage/svn@1884 f6e0daa0-2725-47c6-9c0b-5e6e9cdd0720
      fixed a comment
      What's new
      TIFF images saved with TIFF_DEFLATE compression are saved to images with TIFF_ADOBE_DEFLATE compresssion (TIFF_DEFLATE is obsolete)
      TIFF images saved with TIFF_DEFLATE compression are saved to images with TIFF_ADOBE_DEFLATE compresssion (TIFF_DEFLATE is obsolete)
      What's new
      FreeImage now uses LibWebP 1.2.1 (GIT patch 2021-10-29)
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-10-26)
      FreeImage now uses LibTIFF 4.3.0 (GIT patch 2021-10-26)
      fixed FreeImage_FlipVertical behavior with very large images
      fixed FreeImage_SeekMemory behavior with 64-bit malicious images
      FreeImage now uses LibRaw 0.20.2 (GIT patch 2021-10-26)
      fixed C++11 warnings
      fixed C++11 warnings
      What's new
      fixed FreeImage_Paste behavior with very large images
      What's new
```

###### Things done

`imv` works for me.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151592
base-commit: 4c252f40af8391b4f5efec91db9c6daf1818bd45
