From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Thu, 12 Aug 2021 09:08:23 +0000
Message-ID: <133597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package update

###### Missing

From skimming the diff on `configure.ac`, the new release of SDL2 brings two new, optional dependencies:

- libdecor, for client-side decorations
  - libdecor is not packaged in nixpkgs #133724
- ~~pipewire, for audio~~ This has been added
  - Note that to use it you must use `SDL_AUDIODRIVER=pipewire`, OR disable pipewire-pulse and pipewire-jack, OR build SDL2 without pulseaudio or jack support
  - There are two dependency cycles: SDL2 -> pipewire -> SDL2 (for examples) and SDL2 -> pipewire -> ffmpeg -> SDL2
  - patch that adds pipewire support and breaks the cycle: [gist](https://gist.github.com/jakobrs/23ec7a25041c561cb1a24a72516aee2c)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133597
base-commit: 4abd92c2e21e8b4f3a8a2f7a6991860d5bf1d715
