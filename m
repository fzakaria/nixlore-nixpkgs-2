From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 06 May 2022 20:02:51 +0000
Message-ID: <171855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add some support for [mod_http_file_share](https://prosody.im/doc/modules/mod_http_file_share) available with the new [prosody 0.12.0](https://prosody.im/doc/release/0.12.0). It's not at feature-parity with the old [mod_http_upload](https://modules.prosody.im/mod_http_upload), hence this proposal introduces a new `httpFileShare` group of options. `freeformType` is used for extensibility and we may want to type some options later on.

###### Things done
- [X] Add option `services.prosody.httpFileShare`
- [X] Add an entry in `httpDiscoItems` for cases where the domain is not a sub-domain of the main domain.
- [X] Fix `xmppComplianceSuite` assertion.
- [X] Document that `httpUploadPath` is only for `mod_http_upload` (`mod_http_file_share` stores in `/var/lib/prosody/<escaped-component-name>/`)
- [X] Tested only on my own prosody server and Gajim.

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171855
base-commit: 50b636da4a71664532583c800209e7a9e88c9e36
