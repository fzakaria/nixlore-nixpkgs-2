From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli: 1.18.150 -> 1.18.183
Date: Sun, 22 Nov 2020 11:44:05 +0000
Message-ID: <104588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104588
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix for compatibility issue with python3Packages.colorama: #104421
Related PR: https://github.com/NixOS/nixpkgs/pull/104453

###### Things done
I override the botocore to match with awscli required version.
(not sure if i should have instead bumped the standard botocore)
And also postPatch substitute colorama requirement.

@flokli asked me if I could make this pr in https://github.com/NixOS/nixpkgs/issues/104421

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

I did, and got this fault,
```
error: build of '/nix/store/7xwcd09hb8hn1ffjqx4xws97h5zjbhrs-env.drv' failed
1 package failed to build:
gitAndTools.git-remote-codecommit
```
But that shouldnt be related to this change.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This works when i run it from my own nixrepo here:
https://github.com/afreakk/mynixrepo/commit/5feeb9f29b00b1d4f0508c27952a0f1c0f5de02d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104588
base-commit: 904f124247b94744a1f780f5ecef22a53f41c9a9
