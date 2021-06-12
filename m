From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skytemple: add webkitgtk to buildInputs
Date: Sat, 12 Jun 2021 09:26:55 +0000
Message-ID: <126653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126653
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

WebKit is used for rendering interactive statistics graph, see https://github.com/SkyTemple/skytemple/blob/6413bd9028b658afe20d31a248cf9ea4cb8562e3/skytemple/module/monster/controller/level_up.py#L455. This feature is rather minor, and optional, but may as well put into dependencies if that dependency is actually used. This increases closure size quite a bit (140MB or so), however the impact is pretty much none when using GNOME as `webkitgtk` is used by GNOME, and the package is admittedly quite niche, so 99.99% of NixOS/Nixpkgs users wouldn't be affected.

I tested that this change actually works and enables interactivity in the graph.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126653
base-commit: b94e1977e0c89060d3ba63bbfa6372e0f0d231b3
