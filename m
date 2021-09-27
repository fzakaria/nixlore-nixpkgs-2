From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Mon, 27 Sep 2021 16:32:31 +0000
Message-ID: <139645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139645
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This exposes the directory where vaultwarden will keep its state as an option `stateDir` (useful if e.g. `/var/lib` is not kept between reboots). While it is currently possible to override the required options without adjusting the module (and I have a machine deployed where that is done), it is somewhat awkward and would be nicer to have a dedicated option for this.

Apart from just adjusting the paths, this does two other things:
 - adds the stateDir option as a `ReadWritePath` in the systemd unit, to allow vaultwarden write access to that path even if it's outside of `/var/lib`
 - removes the `StateDirectory` option from the systemd unit – as far as I could tell it's not required, but it does result in systemd creating `/var/lib/bitwarden_rs` if it's not there, and systemd disallows setting it to absolute paths, so it can't easily be changed to the value of `stateDir`

Please note that this wasn't tested with the test in `nixos/tests`, since I couldn't get those to work even with no changes – those on `master` fail because some dependency currently can't fail, those on `nixpkgs-unstable` fail when trying to use firefox to log in.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139645
base-commit: 155a060e96fa493e579b3f942930d849a4477042
