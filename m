From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] octant-desktop: init at 0.18.0
Date: Fri, 26 Mar 2021 10:42:35 +0000
Message-ID: <117677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117677
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

octant-desktop: init at 0.18.0
Unpacked from an AppImage or dmg depending on the platform

Based on the joplin-desktop package, thanks @hugoreeves

I've done a `nix-env -f . -iA octant-desktop` install and the icons and launch works fine in my rofi launcher
The starboard octant plugin I have installed to `~/.config/octant/plugins` also works well

I've done a build of the dmg version on NixOS and the structure looked alright.
Probably worth installing on an x86 mac to test it.

I've made sure that the "binary" for the app-image is called `octant-desktop` so that it doesn't clash with the cli copy of `octant`

Also:

octant cleanup
- Remove unneeded quotes around `${system}`
- Cleanup meta
- Correct the variable names in `update.sh`
  - Luckily even though the names were a jumble the correct shas were being put in the right places

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117677
base-commit: 56592ea2933c3ee837e28f593191924748db3142
