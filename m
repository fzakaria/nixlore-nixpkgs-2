From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hylafaxplus: 7.0.3 -> 7.0.4
Date: Sat, 04 Sep 2021 16:41:49 +0000
Message-ID: <136708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136708
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update hylafaxplus to the newest version.

Release notes: https://hylafax.sourceforge.io/news/7.0.4.php

Also adapt the libitff patch (see commit for details):

- hylafaxplus now accepts libtiff 4.0, 4.1, 4.2, 4.3
- variable types around the patched line changed

Notifying recent hylafaxplus nixpkgs contributor @ajs124: Maybe you can test and/or review this pull request, if you can spare the time.


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Tested:

- sending and receiving faxes works as expected
- sending txt and pdf files works as expected
- `sendfax` options `-d`, `-i`, `-S`, `-h` work as expected
- `faxstat` options `-s`, `-r` work as expected
- sending to a busy, an unresponsive, and a non-fax phone line produce the expected error messages
- tested with iaxmodem (and asterisk), tested with conexant-1.0-compatible modem
- not tested email notification, but notification scripts are called
- not tested other features (polling, pager messages, SSLFax)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136708
base-commit: 2131476fdb3ad680a440ef3706dadf6c7d4a8397
