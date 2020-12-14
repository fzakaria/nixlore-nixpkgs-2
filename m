From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] blender: add option for OptiX
Date: Mon, 14 Dec 2020 08:59:41 +0000
Message-ID: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Added support for OptiX in blender. I added it as an option, just like cudaSupport, so that it wouldn't be mandatory.

I have successfully built this package on my own machine (running NixOS). I don't think the changes are big enough to cause any major problems.

Something worth noting is that this is done in the same way as Arch linux has implemented it: [link](https://github.com/archlinux/svntogit-community/blob/packages/blender/trunk/PKGBUILD)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
(I could successfully build it with a recent clone of nixpkgs)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
(Blender started, and the OptiX render option is both visible and working)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
(Commit message follows the guide lines, I think)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106888
base-commit: cc786acdcecf95b75e5704e004b5a6d109fc0605
