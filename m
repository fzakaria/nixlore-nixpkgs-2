From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (UPDATE: user error) Using `clang++` or `clang` from nixpkgs inside a flake environment on `aarch64-darwin` results in libraries not being found
Date: Thu, 25 May 2023 21:22:51 +0000
Message-ID: <234075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234075
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using `clang++` or `clang` from nixpkgs and inside a flake-provided environment (`devShell`) on `aarch64-darwin` results in libraries not being found. These include, but are not limited to `CoreFoundation` and `libc++abi`. Adding those libraries (among others) to `buildInputs` does not fix the issue, nor does setting the appropriate `CFLAGS`, `LD_LIBRARY_PATH`, `LDFLAGS`, etc. variables work. Seemingly, those variables get ignored.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a `flake.nix` with a `devShell` that has `clang` installed
2. Create sample C++ code that needs to link against `CoreFoundation`
3. Run `clang` provided by nixpkgs
4. Observe linker error `ld: framework not found CoreFoundation` (`ld` is also from nixpkgs)
5. Try providing `darwin.apple_sdk.frameworks.CoreFoundation` (or similar packages that provide the same libraries) and observe the same error
6. (optional) Observe `clang -v` or `clang++ -v` output and observe the correct libraries being provided, but seemingly ignored

You can configure `LDFLAGS`, `LD_LIBRARY_PATH`, `CFLAGS`, etc. and they will seemingly get ignored. If you use `clang` from the xcode toolchain (i.e. `/usr/bin/clang`) then the libraries will be located properly.

I notice both clangs come from `clang-wrapper` and am curious if it requires further configuration or has a bug on `aarch64-darwin`.

### Expected behavior
I expected `clang` and `clang++` to use the libraries provided by nix, as seen in the `NIX_` variables (e.g. `NIX_CFLAGS_COMPILE`).

### Screenshots

n/a

### Additional context

The environment provided by the flake has been activated and entered by both `direnv` and running `nix develop`. The issue has reproduced in both impure and standard `use flake` configurations.

### Notify maintainers

No maintainers provided: https://github.com/NixOS/nixpkgs/blob/b9fd231dea3642a48a8bf65d95649fe75d5cbb3f/pkgs/development/compilers/llvm/11/clang/default.nix

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(nick): `""`
 - nixpkgs: `/nix/store/xqb9d50fr30x4gp394h2v4av1dvxdhfp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234075
