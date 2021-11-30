From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum build fails with multiple pkg-config's errors
Date: Tue, 30 Nov 2021 13:20:24 +0000
Message-ID: <148012.c982629920@nixpkgs.nixlore.dev>
In-Reply-To: <148012@nixpkgs.nixlore.dev>
References: <148012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148012#issuecomment-982629920
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: I also needed to add `graphene` to `buildInputs` to prevent the following error:
```
helvum> The following warnings were emitted during compilation:
helvum> warning: `"pkg-config" "--libs" "--cflags" "graphene-gobject-1.0" "graphene-gobject-1.0 >= 1.10"` did not exit successfully: exit status: 1
helvum> error: failed to run custom build command for `graphene-sys v0.14.0`
helvum> Caused by:
helvum>   process didn't exit successfully: `/build/source/target/release/build/graphene-sys-0bf1fa33ce005a9e/build-script-build` (exit status: 1)
helvum>   --- stdout
helvum>   cargo:rerun-if-env-changed=GRAPHENE_GOBJECT_1.0_NO_PKG_CONFIG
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
helvum>   cargo:warning=`"pkg-config" "--libs" "--cflags" "graphene-gobject-1.0" "graphene-gobject-1.0 >= 1.10"` did not exit successfully: exit status: 1
helvum>   --- stderr
helvum>   Package graphene-gobject-1.0 was not found in the pkg-config search path.
helvum>   Perhaps you should add the directory containing `graphene-gobject-1.0.pc'
helvum>   to the PKG_CONFIG_PATH environment variable
helvum>   No package 'graphene-gobject-1.0' found
helvum>   Package graphene-gobject-1.0 was not found in the pkg-config search path.
helvum>   Perhaps you should add the directory containing `graphene-gobject-1.0.pc'
helvum>   to the PKG_CONFIG_PATH environment variable
helvum>   No package 'graphene-gobject-1.0' found
```
