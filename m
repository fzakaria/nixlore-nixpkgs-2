From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Fri, 31 Jul 2020 11:45:53 +0000
Message-ID: <94329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds [Ryujinx](https://github.com/Ryujinx/Ryujinx), a Nintendo Switch emulator written in C#.

This is my first time doing any dotnet packaging, so I've mainly based this off of [osu-lazer](https://github.com/NixOS/nixpkgs/tree/1d859196574ff05ceb5992c098818a1aedc731e7/pkgs/games/osu-lazer).

The update script for that uses some checks to see if it already has the latest dependencies (for the `deps.nix`), however i could not get that to work here as there are no stable builds.

Upstream does not have stable releases, however dotnet fails when using the regular `unstable-${date}` version convention for git revs. The current versioning is based off of [the official appveyor builds](https://ci.appveyor.com/project/gdkchan/ryujinx?branch=master).

Ryujinx normally tries to write logs next to the executable, so to the nix store. I've added a patch which just puts those in the directory you're launching it from.

Edit: Patch now writes logs to `~/.config/Ryujinx/Logs/` on Linux, and the appropriate directory on other platforms as well.

Closes: #85684

![image](https://user-images.githubusercontent.com/41924494/89032044-0d1d3700-d334-11ea-9e5e-8f33e74c51a0.png)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94329
base-commit: 1ae914680364df1132ddc79f92349f518704ae53
