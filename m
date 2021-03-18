From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Thu, 18 Mar 2021 23:44:51 +0000
Message-ID: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*getting freaky on a friday night yeah*

![Bildschirmfoto von 2021-03-19 00-04-18](https://user-images.githubusercontent.com/23431373/111708732-b0c94200-8846-11eb-8283-484c72b3d2cb.png)

###### Motivation for this change
Packaging the game [Friday Night Funkin'](https://ninja-muffin24.itch.io/funkin). May require some tuning of your PulseAudio device's latency settings to feel comfortable, certainly did for me.

~~As noted in the file the source code is available at https://github.com/ninjamuffin99/Funkin but requires new haxePackages entries & a newer version of Haxe itself (#116953 perhaps, although it needs 4.1.x specifically) to compile. For that reason I've only packaged the prebuilt 64-bit Linux build from the itch.io page for now. I'll give a source build a shot if that PR gets merged, though I've never done anything with Haxe before.~~

We are now building the game from source. Only `x86_64-linux` (any maybe `i686-linux`, untested) compile with our current way of packaging Haxe packages.

The game complains on launch about an updated version being available, ~~but that elusive v0.2.7.1 version lacks a Linux build on itch.io so *¯\\\_(ツ)\_/¯*.~~ that's a currently-broken version check in the game. Pressing space will also fail to bring up the itch.io page because of a hardcoded `/usr/bin/xdg-open`, I've mentioned that problem on a relevant issue of the github repo. Adding a FSH env just to get that to work feels overkill so I didn't bother with it. (Not that I'd know how to make a FSH env for a package either)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116800
base-commit: f24368660b732e94e5b36c6b8be98bcd637678f6
