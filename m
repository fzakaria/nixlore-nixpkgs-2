From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Mon, 22 Feb 2021 07:11:17 +0000
Message-ID: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch from Balbir Singh on the NVIDIA developer forums:

  https://forums.developer.nvidia.com/t/455-23-04-page-allocation-failure-in-kernel-module-at-random-points/155250/79

Fixes the issue described at the top of the thread, i.e. intermittent
crashes (kernel BUG) in nvkms_alloc, by replacing the custom logic for switching
between kmalloc() and vmalloc() with direct calls to kvmalloc() on recent
kernels, and similarly for kfree() and vfree() and kvfree().

On older kernels where kvmalloc() and friends are not available, the existing
custom logic is tweaked to fall back to vmalloc for allocations smaller than
PAGE_SIZE, rather than smaller than 128k.  But this isn't relevant to NixOS,
since our kernel is already new enough for using kmalloc() and friends.

###### Motivation for this change

My system keeps hanging.

Note: making a PR directly to release-20.09 because master has version 260.x of the nvidia drivers, which don't need this patch.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113975
base-commit: 6198890f0d451f7d02e8c9bd28ab5e66ad2523d3
