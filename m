From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] isync: 1.3.4 -> 1.4.0
Date: Thu, 04 Feb 2021 12:24:48 +0000
Message-ID: <111907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111907
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Master/Slave configuration keywords where deprecated and should be
replaced with Far/Near. All users should update their configuration file
accordingly. It's a trivial change and the old Master/Slave keywords
will still work for now but result in the following message:
Notice: Master/Slave are deprecated; use Far/Near instead.

###### Motivation for this change

Not sure if we should also add a NixOS release notes entry for this or not (because existing configurations still work, there's a notice, and there could be only few isync users).

cc @KarlJoad (FYI): At some point https://github.com/nix-community/home-manager/blob/7e5fee4268f53be8758598b7634dff8b3ad8a22b/modules/programs/mbsync.nix should be updated accordingly. I guess the ideal time would be after the next stable NixOS release (so that all users have isync 1.4.x).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111907
base-commit: 1c24ff1f1f5fa9d42a6fa5a377287623def78fe3
