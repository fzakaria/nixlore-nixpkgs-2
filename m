From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dina-font: use fonttosfnt instead of fontforge to generate OTB files
Date: Tue, 15 Jun 2021 14:37:40 +0000
Message-ID: <126955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126955
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using  fontforge results in weird spacing issues in lemonbar-xft: no matter what I try, glyphs seem to have uneven widths.

fonttosfnt 1.2.2 (#126906) [fixed](https://gitlab.freedesktop.org/xorg/app/fonttosfnt/-/merge_requests/11) the last issue I had with the fonttosfnt-generated version; it now renders perfectly at all sizes in lemonbar-xft, firefox, rofi, alacritty and xterm. It's also much lighter than fontforge, so I suggest we switch.

@rnhmjoj do you remember what exactly the Unicode problem you mentioned in 36ca91e25306df0f72332a24c8dd67f7a59552bd was, and if it's still a thing?

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126955
base-commit: b626e8a230073534e244f6a5cc64745175a839f7
