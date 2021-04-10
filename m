From: "SEbbaDK" <SEbbaDK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ranger: Add 'source ranger' support
Date: Sat, 10 Apr 2021 16:07:19 +0000
Message-ID: <119052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119052
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current ranger derivation does not support the `source ranger` trick to easily use ranger as a `cd` replacement for the bash shell.
It might be confusing for people using nix that this behaviour is not supported when it is mentioned in the ranger manual, so this commit adds support for it.

###### Things done
Changed the wrapper to check if the script is being sourced from bash, and automatically uses the `--choosedir` flag to write the path to a temporary file (much as the original ranger file does).
I would have preferred to actually use the code from the `.ranger-wrapped` file that ranger ships with, but it seems rather involved because of the shebangs and mixed python code.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119052
base-commit: 7ed23e37bda780b4b912d5859d352831afb6f46f
