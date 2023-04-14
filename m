From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.neovim - lpeg issue
Date: Fri, 14 Apr 2023 12:44:43 +0000
Message-ID: <226147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226147
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A pkgsCross.aarch64-multiplatform.neovim`

### Expected behavior
```
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TEST>
-- The C compiler identification is GNU 12.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/v5q3v4pryvf4wd3ysilx6qwv7qg1k15h-aarch64-unknown-linux-gnu-stage-final-gcc-wrapper-12.2.0/bin/aarch64-unknown-linux-gnu-gcc - ski>
-- Detecting C compile features
-- Detecting C compile features - done
-- CMAKE_INSTALL_PREFIX=/nix/store/qp688nvsd5pddnhw0ndy45kl8xvx27j2-neovim-unwrapped-aarch64-unknown-linux-gnu-0.9.0
-- CMAKE_BUILD_TYPE=Release
-- Replacing -O3 in CMAKE_C_FLAGS_RELEASE with -O2
-- Checking Lua interpreter: /nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit: line 1: ^?ELF^B^A^A^B<B7>^A<C0>^H@@x^M^A@8: not found
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit: line 2: ^C^L^G^K^H^A^C^D^B^F^E: not found
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit: line 3: can't open ^R^Q^Rc^A: no such file
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit: line 4: syntax error: unexpected "("
-- [/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/luajit] The 'lpeg' lua package is required for building Neovim
-- Checking Lua interpreter: /nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua: line 1: ^?ELF^B^A^A^B<B7>^A<C0>^H@@x^M^A@8: not found
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua: line 2: ^C^L^G^K^H^A^C^D^B^F^E: not found
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua: line 3: can't open ^R^Q^Rc^A: no such file
/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua: line 4: syntax error: unexpected "("
-- [/nix/store/mkbpk1rj0z7vz63xcfjswy4k8siv64zh-luajit-aarch64-unknown-linux-gnu-2.1.0-2022-10-04-env/bin/lua] The 'lpeg' lua package is required for building Neovim
CMake Error at CMakeLists.txt:187 (message):
  Failed to find a Lua 5.1-compatible interpreter


-- Configuring incomplete, errors occurred!
```
### Additional context
This is a cross compilation issue.
First reported in [#216079](https://github.com/NixOS/nixpkgs/issues/216079#issuecomment-1428688831)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8pfc9wfmn73bfz4ha0wmxvggk2wy9mpk-nix-info
copying path '/nix/store/8pfc9wfmn73bfz4ha0wmxvggk2wy9mpk-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 22.11 (Raccoon), 22.11.20230412.87edbd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(esteban): `"nixos-22.11, nixos-unstable, nixpkgs"`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/home/esteban/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226147
