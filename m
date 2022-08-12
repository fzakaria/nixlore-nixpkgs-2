From: "hanckmann" <hanckmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building polars fails with cmake dependency error
Date: Fri, 12 Aug 2022 08:31:42 +0000
Message-ID: <186245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186245
X-GitHub-Login: hanckmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the following shell.nix:
```
let
  pkgs = import <nixpkgs> { };
  pythonEnv = pkgs.python39.withPackages(ps: [
    ps.polars
  ]);
in
pkgs.mkShell {
  packages = [
    pythonEnv
  ];
}
```
2. Create a shell with the shell.nix (I use direnv for this)
3. The dependencies are build en exit with an error.

### Build log
```console
direnv: using nix
[1/0/3 built, 0.0 MiB DL] building python3.9-polars-0.13.19 (buildPhase):    Compiling once_cell v1.10.0direnv: ([/nix/store/r6rc0a2la810p1kcrjkdkcsghm0arb0f-direnv-2.31.0/bin/direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/wxlhr3wwfygqvgia4lwrszayvw7p0i62-python3.9-polars-0.13.19.drv' failed with exit code 1;
       last 10 log lines:
       >   failed to execute command: No such file or directory (os error 2)
       >   is `cmake` not installed?
       >
       >   build script failed, must exit now', /build/polars-0.13.19-vendor.tar.gz/cmake/src/lib.rs:975:5
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `cargo rustc --message-format json --manifest-path Cargo.toml -j 16 --frozen --target x86_64-unknown-linux-gnu --release --lib -- -C link-arg=-s`
       For full logs, run 'nix log /nix/store/wxlhr3wwfygqvgia4lwrszayvw7p0i62-python3.9-polars-0.13.19.drv'.
error: 1 dependencies of derivation '/nix/store/01x9f5c2nlami6cidsm0sbvq2887f75f-python3-3.9.13-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rkc0w9xcv9k0cqk9vf5kb1p850wqrjyf-nix-shell-env.drv' failed to build
direnv: nix-direnv: renewed cache
direnv: export ~XDG_DATA_DIRS
```
### Additional context
I have also tried adding cmake explicitely, via:
```
pkgs.mkShell {
  packages = [
    pkgs.cmake
    pythonEnv
  ];
```
This did not help.

### Notify maintainers
@happysalada

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.05 (Quokka), 22.05.2361.45c9736ed69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(patrick): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186245
