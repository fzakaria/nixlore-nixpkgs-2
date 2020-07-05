From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Sun, 05 Jul 2020 04:27:48 +0000
Message-ID: <92307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using jsoncpp's imported CMake targets currently results in the following error:
```
CMake Error in src/CMakeLists.txt:
  Imported target "JSONCPP::JSONCPP" includes non-existent path

    "/nix/store/gg18a1zlj0wkdlx3qv5549vwhyqiidzg-jsoncpp-1.9.2//nix/store/gg18a1zlj0wkdlx3qv5549vwhyqiidzg-jsoncpp-1.9.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
This happens because jsoncpp uses the `install(EXPORT ...)` CMake function, which does not work with absolute paths in the `CMAKE_INSTALL_INCLUDEDIR` variable. This PR makes the package use a relative path for `CMAKE_INSTALL_INCLUDEDIR`, which is fine in this case because this package does not use split outputs.

cc @ttuegel @cpages @nand0p
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92307
base-commit: f650a8783e25f211b2f5182aa3d9742c8b058836
