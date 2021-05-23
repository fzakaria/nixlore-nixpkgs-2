From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/logiops init
Date: Sun, 23 May 2021 14:36:19 +0000
Message-ID: <124158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`logiops` was requested in #122208.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### To do

The service definition doesn't really specify any options, other than `enable` and `extraConfig`.

@hawkw, [you mentioned that you'd started on a config for this](https://github.com/NixOS/nixpkgs/issues/122208#issuecomment-840671986). Would you like to contribute that to this module?

There's also the accepted [settings RFC](https://github.com/NixOS/rfcs/pull/42) to consider. I think that the `libconfig`-style configs would lend themselves well to this approach, but there doesn't seem to be a parser yet for this in nixpkgs. I had started on this approach before just using `extraConfig`. The code for that is still in the file, commented out. This should be removed before submitting the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124158
base-commit: ab51a2dbd6b5fcc8f6ae467075a2863ecac7c7d0
