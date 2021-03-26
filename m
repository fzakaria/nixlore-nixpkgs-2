From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Enable SRv6 options
Date: Fri, 26 Mar 2021 02:39:16 +0000
Message-ID: <117645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117645
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR enables options related to Segment Routing over IPv6 (SRv6) in the default kernel configuration. [Debian](https://salsa.debian.org/kernel-team/linux/blob/95b3403f61f19e57cf0f6fe43929b71705da61a8/debian/config/config#L7154-7155) and [Arch Linux](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux&id=3f6f1cbf07e2ca1e04be1ca3697c0cfbd263acd9#n1202) already have the options enabled in their default kernels.

Affects 4.10+ kernels. Tested by building `linuxPackages_latest.kernel` and `linuxPackages_4_4.kernel` (unaffected by this change). Also ran `nixos/tests/kernel-latest.nix`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - `nixos/tests/kernel-latest.nix`
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117645
base-commit: 8179fdc3d170d3b03ef54633fdd4815be72c9718
