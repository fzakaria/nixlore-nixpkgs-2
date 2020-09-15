From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libjson-rpc-cpp: 0.7.0 -> 1.3.0, fix build
Date: Tue, 15 Sep 2020 21:19:55 +0000
Message-ID: <98072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98072
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This required a patch to allow it to build with `libmicrohttpd` 0.9.71, which could only be found on an unmerged PR, so I included the patch in-tree so that we had a stable source for this.

Bit of an odd situation though, after having fixed this I realized the only package we have that use(d) this is marked `broken`, so I have little way of testing whether this _actually_ works. ~The result looks about right, though.~ I've just realized the `jsonrpcstub` binary segfaults. I'm putting this on backburner as there are many other issue to take care of for 20.09, but posting it as a draft PR in case anyone interested wants to pick this up.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98072
base-commit: 5a9358ce26699de9b954d2f188a6553be78ac9ad
