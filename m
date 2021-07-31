From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcanberra/libcanberra-gtk2: fix build on darwin
Date: Sat, 31 Jul 2021 23:55:02 +0000
Message-ID: <132262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132262
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `libcanberra`/`libcanberra-gtk2`/`libcanberra-gtk3` packages were marked as broken on commit 806d814516c, but only `libcanberra-gtk3` is broken due to the missing header (caused by #132259).

This commit refactors how to enable GTK support, to mark just `libcanberra-gtk3` as broken and allow building `libcanberra` and `libcanberra-gtk2` on darwin.

`libcanberra` builds but the linker fails with:

    ld: file not found: /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon for architecture x86_64
    clang-7: error: linker command failed with exit code 1 (use -v to see invocation)

Adding `Carbon` to the inputs solves the problem.

`libcanberra-gtk2` builds and the linker finishes without the above error, most likely because it depends on `gtk2-x11` and `gtk2-x11` depends on `Cocoa`. I see no harm having `Carbon` in the inputs for the packages with GTK support too.

Also fix some issues with the derivation:

- Use `pname`/`version` instead of `name`.
- Use `lib.optionalString` to set `postPatch`.
- Only set `passthru` if building with GTK support, and ensure that the proper directory is passed for each GTK version.

###### Motivation for this change

I found that `libcanberra` was marked as broken working on #132248, and I was tracking why. My first attempt on #131999 was wrong because I was building just `libcanberra` and not `libcanberra-gtk{2,3}`.

After checking that only `libcanberra-gtk3` is broken I refactored my previous PR to this improved version.

###### Things done

I can only see that it builds, since it is a library.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132262
base-commit: 3f6e5069a7540e6ba6b65abde8e4d55d5d44fa98
