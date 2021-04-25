From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protontricks: 1.4.4 -> 1.5.0
Date: Sun, 25 Apr 2021 16:02:37 +0000
Message-ID: <120612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120612
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update steam-run.patch to support Pressure Vessel runtime
- Fix adding `$PROTON_DIST_PATH/lib` to `LD_LIBRARY_PATH` when using legacy runtime
- Use `bash` instead of `/bin/sh` now that wrappers are non-POSIX compliant
- Remove `test_run_steam_runtime_not_found` in steam-run.patch instead of using `disabledTests`
- Add import check

###### Motivation for this change
Update to the latest version: https://github.com/Matoking/protontricks/releases/tag/1.5.0 (fixes #119150)

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - Verified installing libraries with Pressure Vessel container (default behaviour)
  - Verified installing libraries without Pressure Vessel container (--no-bwrap)
  - Verified installing libraries with legacy runtime (forced game to use Proton 4.11-13)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120612
base-commit: 9788d31a0e856dd794ef7bccb7eebc9bae75cf21
