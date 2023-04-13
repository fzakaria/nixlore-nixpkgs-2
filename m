From: "adrianord" <adrianord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `cargo-watch` on `aarch64-darwin`
Date: Thu, 13 Apr 2023 15:27:21 +0000
Message-ID: <226031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226031
X-GitHub-Login: adrianord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use `nixos-unstable`
2. add `cargo-watch` to `home.packages`
3. `darwin-rebuild build`

### Build log

```
building the system configuration...
error: builder for '/nix/store/6yshhabmdrvwsd32kvbxs2byg1r02qlp-cargo-watch-8.4.0.drv' failed with exit code 101;
       last 10 log lines:
       > Validating consistency between /private/tmp/nix-build-cargo-watch-8.4.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-cargo-watch-8.4.0.drv-0/cargo-watch-8.4.0-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > Executing cargoBuildHook
       > ++ env CC_aarch64-apple-darwin=/nix/store/1mq693ljrcnrdzmkfiywbzxk9pz2c3m8-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/1mq693ljrcnrdzmkfiywbzxk9pz2c3m8-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/1mq693ljrcnrdzmkfiywbzxk9pz2c3m8-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/1mq693ljrcnrdzmkfiywbzxk9pz2c3m8-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release
       > error: no such command: `auditable`
       >
       >        View all installed commands with `cargo --list`
       For full logs, run 'nix log /nix/store/6yshhabmdrvwsd32kvbxs2byg1r02qlp-cargo-watch-8.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/8hxr13qbpy6dagahifnskq17dbyqd3m9-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/frh68ynkqfyqs7fk0ik0hd8z70vpjb2g-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yas4gz1mq0kw90j7h5zas06wyasfwrm5-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mv00f4phj5rv37ygiasjc5ylp3bxlg6r-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0d6mq62bj7n4rl39yv294h50hf3qcpaf-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/drzb9vycbz748ykgbrn6pgr8psqv5zrx-activation-aordonez.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nrmh97rcjbf3sk0y7dfnplpiasd8gx31-darwin-system-23.05.20230412.fe2ecaf+darwin4.0259125.drv' failed to build
```

### Notify maintainers

@xrelkd 
@ivan 
@tjni (Fixed the build last time it broke, ty)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - channels(aordonez): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226031
