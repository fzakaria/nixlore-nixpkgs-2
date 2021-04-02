From: "xdHampus" <xdHampus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Fri, 02 Apr 2021 22:35:22 +0000
Message-ID: <118368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368
X-GitHub-Login: xdHampus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #110725

###### Things done

All executions appear to work on my system, not sure about `h2patch`.

I tested `glhexen2`, `hexen2` and `h2ded` using the game data published in [the compiled release of hexen2-1.5.9](https://sourceforge.net/projects/uhexen2/files/Hammer%20of%20Thyrion/1.5.9/Linux-x86_64/) found within the `data1` directory. This game data was then placed in my users `.hexen2` directory. They all worked without any glaring issues, had no issues connecting to the dedicated server locally.
Did the same for `glhwcl`, `hwcl` and `hwsv` using the release for hexenworld, found on the former site using the data from the `hw` directory, also no issues there.

Due to not having game data beyond the demo available I am unsure whether the binaries work properly.
In particular, the binary `h2patch`, did not provide a successful result, beyond launching and appropriately recognizing certain .pak files, as it did not support the demo files.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/118368
base-commit: 14952a5abbe695c56fac71d287f5201f366ae0dd
