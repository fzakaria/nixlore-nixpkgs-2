From: "Baltoli" <Baltoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] z3: use cmake build system
Date: Mon, 29 Nov 2021 13:58:05 +0000
Message-ID: <147853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin This is a stab at converting the build script for Z3 over to the CMake system. There were some problems with the API bindings that I encountered and wasn't sure what the best fix would be:
* The OCaml bindings for Z3 aren't supported by its CMake build system, but the current Z3 recipe offers options to configure those bindings. The [documentation](https://github.com/Z3Prover/z3/blob/master/README-CMake.md) doesn't seem to suggest that there's any way to get the OCaml bindings generated using CMake.
* The Python bindings want to install files to a location outside the Z3 package's install tree. I get a message like:
    ```
    CMake Error at src/api/python/cmake_install.cmake:54 (file):
      file cannot create directory:
      /nix/store/5nxpvrfl0p14l90rx5cjy9190ndlbbzb-python-2.7.18/lib/python2.7/site-packages/z3.
      Maybe need administrative privileges.
    Call Stack (most recent call first):
      src/cmake_install.cmake:204 (include)
      cmake_install.cmake:118 (include)
    ```
    what's the usual approach to dealing with this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147853
base-commit: 7c4caf61dbb6b6d418d967c0430b22e521fa508a
