From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lean: substitute release commit sha1 (so upstream oleans are compatible with nixpkgs lean)
Date: Wed, 26 May 2021 15:02:29 +0000
Message-ID: <124507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124507
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The mathlib oleans, obtained with `leanproject get-cache`, were not being used on my machine. Since https://github.com/leanprover-community/lean/pull/140, Lean decides to rebuild oleans if the import transitive closure hash for the file doesn't match. This happened in almost every file because `library/init/version.lean`, which is in the transitive closure of a lot of mathlib files (via `library/init/default.lean`), contains the Git SHA1 commit hash from where Lean was built.

Also, the olean files start with `oleanfile` and then the full version string, which is something like `3.30.0, commit a5822ea47ebc` upstream. Whether this is used for validating oleans depends on the `LEAN_IGNORE_OLEAN_VERSION` build flag. I didn't know if that's on by default, but I figured it wouldn't hurt to include the commit in the version string as well.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124507
base-commit: 544f12ccce1a3d2e5f692f14b5ecef36c20b7dcd
