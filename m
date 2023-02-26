From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustPlatform.buildRustPackage` removes hidden directories from submodules during dependency vendoring when `cargoSha256` is used
Date: Sun, 26 Feb 2023 11:21:06 +0000
Message-ID: <218424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218424
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The fetching of dependency crates in `rustPlatform.buildRustPackage` doesn't copy over folders starting with `.` in submodules when used with `cargoSha256`. In the concrete example this fails because:

- My package depends on the [`oqs-sys`](https://github.com/open-quantum-safe/liboqs-rust/tree/main/oqs-sys) crate
- `oqs-sys` has a git submodule for `liboqs`
- in that git submodule repo there is a folder `.CMake` which contains CMake scripts
- these are sourced during the build of the vendored dependencies using the `build.rs` of `oqs-sys`
- when building with `src = fetchFromGitHub` and `cargoSha256` the build fails, as the `.CMake` dir is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the `rosenpass` package from https://github.com/wucke13/nixpkgs/tree/dev/cargo-lockfile-issue
2. Observe that the build fails due to
   - a missing `.CMake/compiler_opts.cmake`
   - a missing `.CMake/alg_support.cmake`
3. Both of which should be in a submodule of the `oqs-sys` crate
   - https://github.com/open-quantum-safe/liboqs-rust/tree/main/oqs-sys
   - https://github.com/open-quantum-safe/liboqs/tree/49164467b6456a217b09c5d1a6c830abb64fc1a6/.CMake
4. However, when unpacking the cargo vendored dependencies tarball, an `ls -lah` to `oqs-sys/liboqs/` yields no `.CMake` dir

### Expected behavior
I expect the build to work as it [__does__ when using a local `Cargo.lock` file](https://github.com/rosenpass/rosenpass/blob/main/flake.nix#L76-L78).

### Notify maintainers

@figsoda @linsui @sternenseemann @Artturin 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.20230106.2dea899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218424
