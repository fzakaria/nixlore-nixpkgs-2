From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helvum build fails with multiple pkg-config's errors
Date: Tue, 30 Nov 2021 13:18:02 +0000
Message-ID: <148012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148012
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
helvum> The following warnings were emitted during compilation:
helvum> warning: `"pkg-config" "--libs" "--cflags" "gtk4" "gtk4 >= 4.0.0"` did not exit successfully: exit status: 1
helvum> error: failed to run custom build command for `gsk4-sys v0.3.0`
helvum> Caused by:
helvum>   process didn't exit successfully: `/build/source/target/release/build/gsk4-sys-a3a4373b160de622/build-script-build` (exit status: 1)
helvum>   --- stdout
helvum>   cargo:rerun-if-env-changed=GTK4_NO_PKG_CONFIG
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
helvum>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
helvum>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
helvum>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
helvum>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
helvum>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
helvum>   cargo:warning=`"pkg-config" "--libs" "--cflags" "gtk4" "gtk4 >= 4.0.0"` did not exit successfully: exit status: 1
helvum>   --- stderr
helvum>   Package gtk4 was not found in the pkg-config search path.
helvum>   Perhaps you should add the directory containing `gtk4.pc'
helvum>   to the PKG_CONFIG_PATH environment variable
helvum>   No package 'gtk4' found
helvum>   Package gtk4 was not found in the pkg-config search path.
helvum>   Perhaps you should add the directory containing `gtk4.pc'
helvum>   to the PKG_CONFIG_PATH environment variable
helvum>   No package 'gtk4' found
```

### Steps To Reproduce
Build `nixpkgs.helvum` from nixpkgs commit db22325869a05e376dbab1c31ea7664dd5fcf860
(https://github.com/NixOS/nixpkgs/blob/db22325869a05e376dbab1c31ea7664dd5fcf860/pkgs/applications/audio/helvum/default.nix)

### Expected behavior
Build should succeed.

### Additional context

### Notify maintainers
@fufexan @chivay

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211108_7a71621`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - helvum
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148012
