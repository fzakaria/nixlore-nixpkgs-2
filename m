From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 12:36:49 +0000
Message-ID: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in an effort to fix the following build failure shown by
chromium:

    clang++: error: no such file or directory: '/nix/store/fhd89wrmkx6nflzjk0d6waz70bk3zc4i-clang-wrapper-12.0.0/resource-root/share/cfi_blacklist.txt'

As it turns out a change introduced via the gnu-install-dirs.patch
caused `add_compiler_rt_resource_file` to install resource files to
$dev/include (FULL_INCLUDEDIR) instead of $out/share (FULL_DATADIR)
which in turn meant that the clang wrappers we had didn't link those
files to its resource root at all.

Alternative fix to this would have been to link
compiler-rt.dev/include/*.txt to the wrappers resource-root/share as
well, but since this was handled inconsistently across the patch anyways
(the dfsan list is installed correctly), opt to handle this
consistently within the patch.

llvmPackages_{5,6} install the resource files to a completely different
location and need separate investigation.
```
lr $(nix-build -A llvmPackages_12.stdenv.cc)/resource-root/share/
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/asan_blacklist.txt
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/cfi_blacklist.txt
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/dfsan_abilist.txt
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/hwasan_blacklist.txt
/nix/store/5i59ga5gfw08mg1cxyya5dspw2m63gai-clang-wrapper-12.0.0/resource-root/share/msan_blacklist.txt
```
###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123103
base-commit: d151b2fb41340951e56d205e084e5ec0014a95e3
