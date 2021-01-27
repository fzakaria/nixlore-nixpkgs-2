From: "anandsuresh" <anandsuresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/63] [20.09] Backport changes to terraform and terraform-providers
Date: Wed, 27 Jan 2021 22:42:00 +0000
Message-ID: <110964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110964
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Terraform has undergone some major changes which makes it unusable with v20.09; mainly a change that prevents using symlinks to identify plugins. Terraform implemented this change to prevent infinite loops when trying to search for plugins. However, this breaks terraform since the nix-store relies heavily on symlinks.

This commit backports the latest changes from master to ensure terraform runs as expected on v20.09.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110964
base-commit: b5339fc8d5cb87145e3c33d9850f6a607e6ac0af
