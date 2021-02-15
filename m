From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: improve cross compilation with clang
Date: Mon, 15 Feb 2021 20:23:13 +0000
Message-ID: <113225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pursuing to cross-compile a Linux kernel on Darwin. I have [succeeded locally](https://gist.github.com/mroi/de2adc196e5926ab6dae936042ae4b61), but some changes are required to make things work. This PR is one cornerstone of these changes.

The derivation which creates the Linux configuration file currently assumes that all compilers (build and host) are gcc-based. This is not true when cross-compiling on Darwin, where the host compiler is clang. I fixed this by setting the `CC`, `HOSTCC`, and `HOSTCXX` variables in a cross-friendly way. I also needed to pass along the variables to the `make` launched from within `generate-config.pl`.

The change has no impact for regular kernel builds on Linux, as the `cc` and `c++` executables are pointing to gcc. I have successfully tested building a kernel on Linux. Please advise if there is more I should test.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113225
base-commit: 594a8859129863e62326980556e3b5a6ee5252cb
