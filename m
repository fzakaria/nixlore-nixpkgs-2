From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lockdep: 4.1.2 -> 5.0.21, fix build, enable tests
Date: Thu, 17 Sep 2020 23:05:22 +0000
Message-ID: <98184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98184
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF: #97479

This required a bit of an overhaul to ensure we're compiling against *this* kernel's headers, not those in glibc which are presumably from some other random kernel version. I looked at using the `makeKernelHeaders` function used to build `linuxHeaders`, but it's really designed to work with just our current main kernel version. So I just provided `flex` and `bison` and let `make headers_install` do its thing.

While it would be nice to use a kernel version we already ship elsewhere or update to a more recent kernel version, the userspace lockdep tool is apparently not very heavily maintained and the build of this tool reportedly got broken soon after the release chosen here.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98184
base-commit: 1ae3671fdb5611a0264e990ef9418a9567e82f3e
