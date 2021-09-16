From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/postfix: Use better types for submissionOptions and submissionsOptions
Date: Thu, 16 Sep 2021 23:41:34 +0000
Message-ID: <138205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138205
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`services.postfix.submissionOptions` and `services.postfix.submissionsOptions` use `types.attrs` which doesn't respect `lib.mkOverride` and friends. I'm trying to build up an e-mail server based off of simple-nixos-mailserver, which provides a fantastic set of defaults. However, to override some of these options, I have to use `lib.mkOverride`. This works fine for `services.postfix.config` which is defined with type  `attrsOf ...`. However, `submissionOptions` and `submissionsOptions` use `attrs` which don't seem to respect the mkOverride system.

Based on the module source, it appears as if the value of the attrs must be strings anyway, since the value is directly interpolated into the `master.cf` file. Thus, I don't think this change should break anything.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/138205
base-commit: a3da24e504d1946c5649d75e5055327d6f822b80
