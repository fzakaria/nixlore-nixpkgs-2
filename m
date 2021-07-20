From: "khovansky-al" <khovansky-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emscripten: 2.0.1 -> 2.0.25
Date: Tue, 20 Jul 2021 04:19:39 +0000
Message-ID: <130706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130706
X-GitHub-Login: khovansky-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Taking advantage of latest SIMD spec in WASM requires a much newer version of emscripten as well as (yet unreleased) clang 13 and a newer binaryen.

This PR updates emscripten to v2.0.25 (latest tag release). Binaryen and llvm were updated to revisions specified in [emscripten releases repo](https://chromium.googlesource.com/emscripten-releases/) DEPS file. See [emscripten-releases-tags](https://github.com/emscripten-core/emsdk/blob/main/emscripten-releases-tags.txt) for the mapping of tags in `emscripten-releases` to emscripten versions.
I imagine `llvm_git` could be updated any moment which could at some point break emscripten. Not sure what would be the best course of action, as `llvm_git` doesn't seem to allow overrides.

Starting with clang 12, one of LLVM's modules is miscompiled under gcc resulting in random segfaults when precompiling emscripten libraries cache. I added a workaround taken from the bug's page: https://bugs.llvm.org/show_bug.cgi?id=50611

As for testing, out of `emscriptenPackages` on current master only `zlib` appears to be building. `libxml2`, `xmlmirror` and `json_c` are already broken.
I made adjustments that keep `zlib` building as well as fix `libxml2` and `json_c`. `xmlmirror` appears to be more deeply broken and I don't have time to fix it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130706
base-commit: 19d42e37fa86ddc6774aad46f296964c7653c1b9
