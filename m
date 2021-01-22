From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mtxclient: Remove unneeded dependencies, add myself as maintainer.
Date: Fri, 22 Jan 2021 09:57:31 +0000
Message-ID: <110457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110457
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
mtxclient dropped dependencies on [zlib](https://github.com/Nheko-Reborn/mtxclient/commit/1018c0822b80cdfc5d6b589fe94d1fd759113ef6) and [libsodium](https://github.com/Nheko-Reborn/mtxclient/commit/5baba997091ea5f3fc8879b7eea4a811b6dc2afe). They should be removed from the package.

I verified that they are not referenced by CMakeLists.txt any more, so the actual build isn't changed at all. On top of that nheko is currently the only depending package made by the same developers, so no weird edge cases should happen.
On top of that I'm currently using nheko with these changes without any issues.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110457
base-commit: bbaff89ceb389e9c21a90eefac60ebc9853144be
