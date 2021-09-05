From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/tracy: fix on Darwin
Date: Sun, 05 Sep 2021 22:15:41 +0000
Message-ID: <136818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136818
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously making it not build, which I just turned off the warning for, which fixes it:
```
clang++ -c -I/nix/store/w98iga6pdhrg4qa8s70zps5wnp5nsnbp-glfw-3.3.4/include -I/nix/store/j0kyj072aks2x9r30fzwh8hx2kcyjsjq-capstone-4.0.2/include/capstone -I/nix/store/j8kqdc1qg0a2d2r2nc5hqjgsih9awmrl-freetype-2.11.0-dev/include/freetype2 -I../../../imgui -I../../libs/gl3w -O3 -flto -march=native -std=c++17 -D"DISPLAY_SERVER_X11" -DNDEBUG -DIMGUI_IMPL_OPENGL_LOADER_GL3W -DIMGUI_ENABLE_FREETYPE ../../src/main.cpp -o obj/release/o/o/o/../../src/main.o
../../../server/TracyView.cpp:649:34: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
            ImGui::TextDisabled( CompressionDesc[idx] );
                                 ^~~~~~~~~~~~~~~~~~~~
../../../server/TracyView.cpp:649:34: note: treat the string as an argument to avoid this
            ImGui::TextDisabled( CompressionDesc[idx] );
                                 ^
                                 "%s",
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136818
base-commit: f94d1db2c9ed5c0fc59a7bcea235220896efdab4
