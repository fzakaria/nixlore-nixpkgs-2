From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fish: Fix foreign-env function path
Date: Sun, 24 Jan 2021 13:08:00 +0000
Message-ID: <110689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110689
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix the broken `foreign-env` path in the `sourceEnv` function of `fish.nix`. Without the fix I get errors like these:
```
/etc/fish/config.fish (line 6): 
fenv source /etc/fish/foreign-env/shellInit > /dev/null
^
from sourcing file /etc/fish/config.fish
	called on line 39 of file /nix/store/j6k8pvb73n68landa81c173fx45qn4q5-fish-3.1.2/etc/fish/config.fish
from sourcing file /nix/store/j6k8pvb73n68landa81c173fx45qn4q5-fish-3.1.2/etc/fish/config.fish
	called during startup
/etc/fish/config.fish (line 40): 
fenv source /etc/fish/foreign-env/interactiveShellInit > /dev/null
^
from sourcing file /etc/fish/config.fish
	called on line 39 of file /nix/store/j6k8pvb73n68landa81c173fx45qn4q5-fish-3.1.2/etc/fish/config.fish
from sourcing file /nix/store/j6k8pvb73n68landa81c173fx45qn4q5-fish-3.1.2/etc/fish/config.fish
	called during startup
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110689
base-commit: 513a3ea66508726937f65c257c79edd67059cef6
