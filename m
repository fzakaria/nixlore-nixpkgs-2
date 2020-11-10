From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wine: add MinGW-w64 support
Date: Tue, 10 Nov 2020 22:57:20 +0000
Message-ID: <103358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Makes it easier to compile wine with MinGW-64 support (See #103102)

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)

  Currently, the closure size is dramatically increased by this change:
  - **wine32** (minimal): 829.3M -> 2.6G
  - **wine64** (minimal): 912.5M -> 2.6G
  - **wineWow** (minimal): 1.5G -> 4.9G

   It looks like development header files from `mingw-64-gcc` are being referenced in all DLLS under `lib/wine`. For example, these paths are referenced in the wine32 build:
   ```
   /nix/store/4pif79nqpcigcrq3934p0jaijq24dy3v-i686-w64-mingw32-stage-final-gcc-debug-9.3.0/i686-w64-mingw32/sys-include
   /nix/store/lwlaj95fph6gbvvcnnzg1pws9vqa1np7-mingw-w64-6.0.0-i686-w64-mingw32-dev/include
   /nix/store/xrswl3dhfjb3zi4dri7ijwzp2ql4zjkv-mingw-w64-6.0.0-i686-w64-mingw32-headers/include
   /nix/store/xrswl3dhfjb3zi4dri7ijwzp2ql4zjkv-mingw-w64-6.0.0-i686-w64-mingw32-headers/include/psdk_inc
   ```

   Once binutils 2.34 is [merged to master](https://github.com/bminor/binutils-gdb/commit/70cf683455e1a3429d517a2e25a36c438474cfde) we can re-enable stripping to avoid this closure size increase.
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@avnik @bendlas @7c6f434c @cawilliamson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103358
base-commit: df89889a674d63082b79868d7774c5855cb31461
