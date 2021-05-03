From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify-unwrapped: 20.09 backport: 1.1.26.501 -> 1.1.55.498
Date: Mon, 03 May 2021 03:27:14 +0000
Message-ID: <121553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121553
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…a83c60

backport the changes in master to 20.09.
includes:

 * ffmpeg4 migration (#120705)
 * rename to spotify-unwrapped
 * high dpi override support
 * gtk2->gtk3
 * 20.09 specific: curlWithGnuTls

###### Motivation for this change

Mostly #120705 .

NOTE: I am not sure how I feel about renaming this to spotify-unwrapped in 20.09. This will break peoples configs if they have nonFreeFilter set to "spotify" instead of spotify-unwrapped. Those types of changes are best for major upgrades IMO.

The rest of the changes I'm OK with.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/121553
base-commit: dc326c78a93862efb30a76216f527a56496e6284
