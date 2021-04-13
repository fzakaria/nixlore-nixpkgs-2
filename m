From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin-media-player: init at 1.3.1
Date: Tue, 13 Apr 2021 07:00:03 +0000
Message-ID: <119293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119293
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Added the [new native jellyfin-media-player](https://github.com/iwalton3/jellyfin-media-player), which will possibly replace the desktop-mode of the existing jellyfin-mpv-shim in the future (https://old.reddit.com/r/jellyfin/comments/mm5f5v/jellyfin_media_player_more_progress/gtq4qtk/).

~~Currently pulling the latest commit + patch from an open PR to fix wayland compatiblity (or else the executable needs to be run with `QT_QPA_PLATFORM=xcb ...` under wayland). Will use the next tagged release - until then leaving this as a draft.~~

~~Will try to add an darwin build as well.~~ Added a darwin build. Because i only got a VM i wasn't able to play any files due to missing hardware acceleration.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/4fizbywqgif5kixvjsdixm9znagr7xrs-jellyfin-media-player-unstable-2021-04-13	 852.1M
/nix/store/744nflsl58wav3dmj0pqh6fjv2531a9x-jellyfin-media-player-unstable-2021-04-13	 620.5M (macOS)
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119293
base-commit: ccabc238a8bd142e58c2cd8db8ebd78ab38555d9
