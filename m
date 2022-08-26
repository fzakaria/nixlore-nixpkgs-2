From: "rantlivelintkale" <rantlivelintkale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octavePackages.signal: 1.4.1 -> 1.4.2
Date: Fri, 26 Aug 2022 23:05:51 +0000
Message-ID: <188443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188443
X-GitHub-Login: rantlivelintkale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

 ** The compiled functions have been made compatible with recent changes in
    the development version of Octave.

 ** Minor bug fixes and documentation improvements have been made to the
    following functions:

      cplxreal    cheb2ap     buffer
      data2fun    ss2zp       clustersegmen
      ncauer      cohere      csd
      pburg       pwelch      pyulear
      tfe         invfreq     invfreqs
      invfreqz    upfirdn

 ** The following new functions have been added to the signal package:

      sos2ss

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Additional notes
Signal 1.4.1 was broken with the newer octave version and refused to install. Communications, which depends on this, failed to build, but I don't know if it's related to the newer version. @KarlJoad

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188443
base-commit: 692574660e1f1e397b6e48065c931e8758c5ad16
