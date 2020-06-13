From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] opencv3, opencv4: use openblasCompat
Date: Sat, 13 Jun 2020 20:50:38 +0000
Message-ID: <90259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90259
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Without `master`'s fix in #83888, `opencv3` and `opencv4` end up with an 8-byte `openblas`, which it does work with. However this causes the python bindings to also end up with an 8-byte `openblas`, which `numpy` doesn't work with. Force 4-byte `openblas` for `opencv`.

This is quite a big rebuild (for me, given my current setup), so I've only checked some key reverse dependencies (`facedetect` `digikam` `gmic` `gimpPlugins.gmic` `python37Packages.vidstab` `gmic-qt`) on linux x86_64 and macos 10.14.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/90259
base-commit: e350840f0a94c0c7a26f8c17b3df8ab352498c48
