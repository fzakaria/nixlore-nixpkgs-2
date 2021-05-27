From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Thu, 27 May 2021 16:02:21 +0000
Message-ID: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes: https://github.com/NixOS/nixpkgs/issues/97422
Fixes: https://github.com/NixOS/nixpkgs/pull/104343

Tested with `jane` user uncommented in generated `configuration.nix`:
- [X] New `nixos-install` with new `nixpkgs` - promts for username, `jane` or `root`.
If `users.mutableUsers` is set to `false` or one of users have delared password in config, it doesn't asks any passwords.
- [X] New `nixos-install` with old `nixpkgs` - promts for username, only `root`.
- [X] Old `nixos-install` with new `nixpkgs` - asks for `root` password, just like before.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Added a release notes entry if the change is major or breaking
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124602
base-commit: 76214c5d422b0f483ca391c2c2f45314fc4bdc62
