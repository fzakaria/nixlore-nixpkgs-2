From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 09:10:02 +0000
Message-ID: <186917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds [Vosk](https://alphacephei.com/vosk/), an offline speech recognition service. It is part of [Summer of Nix](https://summer.nixos.org/) to allow live transcriptions with Jitsi Meet, for which Vosk is required.

It consists of several parts:

 * The main vosk library, including alpha cephei’s fork of kaldi, which is incompatible with the current kaldi derivation in nixpkgs
 * The python bindings/library to vosk (includes `vosk-transcriber` command line tool)
   + There are also other bindings available, but the python ones are required for vosk-server, so I only packaged them
   + I’m not sure if this is the correct way to handle a library that also includes (multiple) language bindings. I wanted to separate them and not put the library itself in python-modules, because it provides bindings for a lot of languages.
 * The language models for vosk. I packaged the main model directly provided by Vosk, when this is not available the small model and/or a third-party one
 * The vosk-server WebSocket server
 * A NixOS module for vosk-server
 * A NixOS integration test for vosk-server
   + It does not use any of the pre-packaged models because their memory consumption is too high and updates to them could make the test fail

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [X] (Module addition) Added a release notes entry if adding a new NixOS module
  - [X] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186917
base-commit: f8cc46e4930efdad1e06e251330fbd7064b52ab5
