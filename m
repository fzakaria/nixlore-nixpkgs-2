From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Thu, 21 Jul 2022 17:26:42 +0000
Message-ID: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Implements the package request in https://github.com/NixOS/nixpkgs/issues/173745

cups-pdf is a cups printer backend that turns print jobs into pdf files.

* This does not package cups-pdf from https://www.cups-pdf.de/, but a fork cups-pdf-to-pdf from https://github.com/alexivkin/CUPS-PDF-to-PDF .  It claims to try harder to preserve searchable text in pdf files where the original cups-pdf rasterizes pdf files producing large pdf files with embedded images.

  https://github.com/alexivkin/CUPS-PDF-to-PDF/blob/c14428c2ca8e95371daad7db6d11c84046b1a2d4/README.md
  https://bugs.launchpad.net/ubuntu/+source/cups-pdf/+bug/366949

* A NixOS module is included that, if enabled, installs a cups-pdf printer backend and a cups queue for that printer so that one can print to pdf without further ado.  The module is quite flexible: It permits to install several cups-pdf backend "instances" (so one can use different configurations), and it can be told *not* to install a cups queue, so the user can install one or even several queues (again with varying configurations) if needed.

  Note that cups calls its backend processes with an ordinary user account, but cups-pdf wants to be called with root privileges because it assigns the print job's owner as ownership to the produced files.  Since we don't want to change the cups configuration so that it calls every program with root privileges, this NixOS module installs a suid root wrapper.  The wrapper is configured such that only cups (only the `lp` group) can call it.

* A NixOS test is also added that uses cups-pdf to generate pdf files, then checks if they contain the printed text.

  Note that currently, cups-pdf-to-pdf produces small and searchable pdf files, but the text is "garbled", i.e., characters are reassigned randomly.  This is a known issue and I don't know how to fix it:

  https://github.com/alexivkin/CUPS-PDF-to-PDF/issues/7

  So the test checks the pdf by rasterizing it, then applies OCR.

* As there is already a package request (see above),  this change might warrant a mention in the release notes.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- cups-pdf-to-pdf

###### References

* [cups-pdf-to-pdf README](https://github.com/alexivkin/CUPS-PDF-to-PDF/blob/c14428c2ca8e95371daad7db6d11c84046b1a2d4/README.md)
* [cups-pdf-to-pdf in Repology](https://repology.org/project/cups-pdf-to-pdf/versions)
* [cups-pdf README](https://fossies.org/linux/cups-pdf/README)
* [cups-pdf in Repology](https://repology.org/project/cups-pdf/versions)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182360
base-commit: 41e1aed187c952ab0a2883adbe0a36aacfafbba4
