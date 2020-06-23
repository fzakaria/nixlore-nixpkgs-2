From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ZFS: Ask for stage 2 encryption passwords using systemd-ask-password
Date: Tue, 23 Jun 2020 10:30:29 +0000
Message-ID: <91344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91344
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, ZFS pools that do not contain the system root file system can only have encrypted datasets that use key files. They cannot use `keylocation=prompt`. This PR fixes this by prompting for passphrases using `systemd-ask-password`.

This PR also ensures Plymouth users can take advantage of this by enabling `systemd-ask-password-plymouth.service`. I did have to steal one line from #84158, specifically `mkdir /run/plymouth`. This will have the added benefit of allowing other services to use `systemd-ask-password` during boot without breaking for plymouth users. Note that you need to set `virtualisation.useBootLoader = true` in order to test plymouth with `nixos-rebuild build-vm`.

Relevant: #84158, #88789

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91344
base-commit: 83ec61c486bd219e9941046557d4cfa7a2de3065
