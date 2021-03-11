From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fhs-userenv-bubblewrap: Add store path to readlink
Date: Thu, 11 Mar 2021 13:54:24 +0000
Message-ID: <115936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115936
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[This](https://github.com/NixOS/nixpkgs/commit/df4761d45082d94f6a469bbcab71cee1e31719da#diff-13e68e7f90a4c9c68c723958f598a9e27c76ba887c388d0a49e75d67637c96b8) commit added a call to `readlink` from core utils, but expected it to be in the users path as the command was run. This patch hardcodes the store path into the script, so it can be run even without a suitable `PATH` set.

Found this out since I use `systemd-run` to start graphical programs in clean environments, which caused Steam to fail to start. All starts up fine on my machine after this change.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115936
base-commit: 354a880a3e546124c606e26f658a4452c6eeefd6
