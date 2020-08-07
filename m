From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: 2020.801.0 -> 2020.806.0
Date: Fri, 07 Aug 2020 02:14:51 +0000
Message-ID: <94833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94833
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump version.

While testing, I also discovered that this build of osu-lazer was unable to play multiplayer, due to some unusual and presumably misinformed hash/tamper check of a game component (`osu.Game.dll`), so I've made a patch to hardcode it to a hash from their appimage (the version itself appears to be irrelevant), though I can integrate the process of acquiring this hash into the Nix derivation if necessary.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94833
base-commit: 1365b9ac700aabe8dc959e9897bc1376e416c553
