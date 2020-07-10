From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox{,-bin}: add 'mesa', for wayland/drm
Date: Fri, 10 Jul 2020 02:59:09 +0000
Message-ID: <92823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92823
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Woot! This puts to bed the mystery of why our Firefox builds (firefox, firefox-bin, latest.firefox-nightly-bin, etc) all report `wayland` instead of `wayland/drm` under `about:support`.

From the source here https://searchfox.org/mozilla-central/source/widget/gtk/DMABufLibWrapper.cpp#157 I enabled logging, ran Firefox and determined it was lacking `libgbm` which I know comes from mesa.

My understanding is that this should provide significant benefits, and maybe have implications for enabling some perf gains that were meant to be enabled with the previous vaapi-enablement.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92823
base-commit: 50bf24bac4f479587f5feffaf42086ec7068d1ad
