From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failures: `qutebrowser`, `python-adblock`
Date: Tue, 28 Feb 2023 05:45:36 +0000
Message-ID: <218742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218742
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Ran on `master` at 6d945d280326d15b1850c0df3219d8d40d1735f9 .
```sh
nix-build -A qutebrowser
```
### Build log
```
these 2 derivations will be built:
  /nix/store/4dqrrd91k7m7jvcpm3nwnlr0z4ifayi7-python3.10-adblock-0.6.0.drv
  /nix/store/95d9w6r4865iyyjk4zccl4blxm52y3s5-qutebrowser-2.5.2.drv
building '/nix/store/4dqrrd91k7m7jvcpm3nwnlr0z4ifayi7-python3.10-adblock-0.6.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/gqvxv5mz9hfahapfvv1jfzb02m3cxmck-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/826dvfypzbkvnq85dg16fz5nwklhx6qh-adblock-0.6.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/web/static/index.html
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/adblock-0.6.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
no configure script, doing nothing
building
Executing maturinBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/c++ maturin build --jobs=8 --frozen --target x86_64-unknown-linux-gnu --manylinux off --strip --release
💥 maturin failed
  Caused by: The following metadata fields in `package.metadata.maturin` section of Cargo.toml are removed since maturin 0.14.0: classifier, requires-python, please set them in pyproject.toml as PEP 621 specifies.
error: builder for '/nix/store/4dqrrd91k7m7jvcpm3nwnlr0z4ifayi7-python3.10-adblock-0.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/adblock-0.6.0-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > configuring
       > no configure script, doing nothing
       > building
       > Executing maturinBuildHook
       > ++ env CC_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0/bin/c++ maturin build --jobs=8 --frozen --target x86_64-unknown-linux-gnu --manylinux off --strip --release
       > 💥 maturin failed
       >   Caused by: The following metadata fields in `package.metadata.maturin` section of Cargo.toml are removed since maturin 0.14.0: classifier, requires-python, please set them in pyproject.toml as PEP 621 specifies.
       For full logs, run 'nix log /nix/store/4dqrrd91k7m7jvcpm3nwnlr0z4ifayi7-python3.10-adblock-0.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/95d9w6r4865iyyjk4zccl4blxm52y3s5-qutebrowser-2.5.2.drv' failed to build
```
### Additional context

Was building my system running `nixos-unstable`.
While building `qutebrowser`, the dependency `python-adblock` failed to build due to `maturin` `0.14.0` removing support for certain metadata fields in `Cargo.toml`.

Fix could be similar to #218644, but I'm not well-versed in Python packaging.

### Notify maintainers

@dotlambda

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230123.c5c7778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218742
