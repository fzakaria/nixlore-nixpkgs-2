From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: fix build
Date: Fri, 03 Feb 2023 14:50:59 +0000
Message-ID: <211872.c1415981135@nixpkgs.nixlore.dev>
In-Reply-To: <211872@nixpkgs.nixlore.dev>
References: <211872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211872#issuecomment-1415981135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have regressed another time, without any change to the package itself:

```
this derivation will be built:
  /nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv
building '/nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv' on 'ssh://root@box.flokli.de'...
copying 0 paths...
unpacking sources
unpacking source archive /nix/store/zvmg2k2spwir50p47r6092b0f9zgl958-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/pn1m0x87v0pvnj98a04384cnhvp3agan-helvum-0.3.4-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/helvum-0.3.4-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/lib --libexecdir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/libexec         --bindir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/bin --sbindir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/sbin         --includedir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/include         --mandir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/man --infodir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/info         --localedir=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4  
The Meson build system
Version: 0.64.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: helvum
Project version: 0.3.4
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.66.1)
Rust linker for the host machine: rustc -C linker=gcc ld.bfd 2.39
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: /nix/store/v73ppkjk196bwsjm6yy9yv80bdq7q68v-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.74.3
Run-time dependency gtk4 found: YES 4.8.3
Run-time dependency libpipewire-0.3 found: YES 0.3.65
Program desktop-file-validate found: YES (/nix/store/h0hgwa1s9lmap22vnj648zja6yijblcy-desktop-file-utils-0.26/bin/desktop-file-validate)
Program appstream-util found: NO
Program cargo found: YES (/nix/store/yga9pp0ir4g74p6fv37500pi1jif9gkb-cargo-1.66.1/bin/cargo)
Message: Building in release mode
Configuring org.pipewire.Helvum.desktop using configuration
Configuring org.pipewire.Helvum.metainfo.xml using configuration
Program gtk4-update-icon-cache found: YES (/nix/store/n1k0lx3r6s30w4qmijsifna8p3jlkrxk-gtk4-4.8.3/bin/gtk4-update-icon-cache)
Program update-desktop-database found: YES (/nix/store/h0hgwa1s9lmap22vnj648zja6yijblcy-desktop-file-utils-0.26/bin/update-desktop-database)
Build targets in project: 1

helvum 0.3.4

  User defined options
    auto_features: enabled
    bindir       : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/bin
    buildtype    : plain
    includedir   : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/include
    infodir      : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/info
    libdir       : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/lib
    libexecdir   : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/libexec
    localedir    : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/locale
    mandir       : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/share/man
    prefix       : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4
    sbindir      : /nix/store/x9bgg20v1xa4ysa7jmrj8n8wgz3pn1i1-helvum-0.3.4/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/gdfxcgs196s73k3gldf48haazr6vvxbi-ninja-1.11.1/bin/ninja
meson: enabled parallel building
building
build flags: -j64
[0/1] Generating src/cargo-build with a custom command
   Compiling serde v1.0.136
   Compiling smallvec v1.8.0
   Compiling pkg-config v0.3.24
   Compiling libc v0.2.116
   Compiling heck v0.4.0
   Compiling version-compare v0.1.0
   Compiling proc-macro2 v1.0.36
   Compiling version_check v0.9.4
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.86
   Compiling anyhow v1.0.53
   Compiling memchr v2.3.4
   Compiling bitflags v1.3.2
   Compiling cfg-if v1.0.0
   Compiling either v1.6.1
   Compiling futures-core v0.3.19
   Compiling glob v0.3.0
   Compiling unicode-segmentation v1.8.0
   Compiling log v0.4.14
   Compiling futures-task v0.3.19
   Compiling futures-util v0.3.19
   Compiling unicode-width v0.1.9
   Compiling regex-syntax v0.6.25
   Compiling minimal-lexical v0.2.1
   Compiling pin-project-lite v0.2.8
   Compiling pin-utils v0.1.0
   Compiling strum v0.21.0
   Compiling strsim v0.8.0
   Compiling slab v0.4.5
   Compiling ansi_term v0.12.1
   Compiling humantime v2.1.0
   Compiling vec_map v0.8.2
   Compiling futures-channel v0.3.19
   Compiling bindgen v0.59.2
   Compiling termcolor v1.1.2
   Compiling version-compare v0.0.11
   Compiling lazy_static v1.4.0
   Compiling lazycell v1.3.0
   Compiling once_cell v1.9.0
   Compiling rustc-hash v1.1.0
   Compiling peeking_take_while v0.1.2
   Compiling shlex v1.1.0
   Compiling ucd-trie v0.1.3
   Compiling gio v0.15.4
   Compiling radium v0.5.3
   Compiling lexical-core v0.7.6
   Compiling autocfg v1.0.1
   Compiling futures-io v0.3.19
   Compiling static_assertions v1.1.0
   Compiling wyz v0.2.0
   Compiling funty v1.1.0
   Compiling tap v1.0.1
   Compiling arrayvec v0.5.2
   Compiling cc v1.0.72
   Compiling ryu v1.0.9
   Compiling nix v0.14.1
   Compiling cfg-if v0.1.10
   Compiling void v1.0.2
   Compiling cookie-factory v0.3.2
   Compiling textwrap v0.11.0
   Compiling libloading v0.7.3
   Compiling pest v2.1.3
   Compiling heck v0.3.3
   Compiling itertools v0.10.3
   Compiling clang-sys v1.3.0
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling nom v7.1.0
   Compiling nom v6.2.1
   Compiling memoffset v0.6.5
   Compiling cfg-expr v0.9.1
   Compiling cfg-expr v0.8.1
   Compiling aho-corasick v0.7.15
   Compiling bitvec v0.19.6
   Compiling errno v0.2.8
   Compiling quote v1.0.15
   Compiling atty v0.2.14
   Compiling which v4.2.4
   Compiling clap v2.34.0
   Compiling regex v1.4.6
   Compiling semver-parser v0.10.2
   Compiling semver v0.11.0
   Compiling rustc_version v0.3.3
   Compiling cexpr v0.6.0
   Compiling field-offset v0.3.4
   Compiling env_logger v0.9.0
   Compiling futures-executor v0.3.19
   Compiling toml v0.5.8
   Compiling signal v0.7.0
   Compiling system-deps v6.0.1
   Compiling glib-sys v0.15.4
   Compiling gobject-sys v0.15.1
   Compiling gio-sys v0.15.4
   Compiling cairo-sys-rs v0.15.1
   Compiling pango-sys v0.15.1
   Compiling gdk-pixbuf-sys v0.15.1
   Compiling graphene-sys v0.15.1
   Compiling gdk4-sys v0.4.2
   Compiling gsk4-sys v0.4.2
   Compiling gtk4-sys v0.4.5
   Compiling thiserror-impl v1.0.30
   Compiling strum_macros v0.21.1
   Compiling thiserror v1.0.30
   Compiling proc-macro-crate v1.1.0
   Compiling system-deps v3.2.0
   Compiling glib-macros v0.15.3
   Compiling gtk4-macros v0.4.3
   Compiling libspa v0.4.1
   Compiling libspa-sys v0.4.1
   Compiling pipewire-sys v0.4.1
   Compiling glib v0.15.4
   Compiling pipewire v0.4.1
error[E0425]: cannot find value `PW_KEY_NODE_TARGET` in crate `pw_sys`
   --> /build/helvum-0.3.4-vendor.tar.gz/pipewire/src/auto/keys.rs:164:28
    |
164 | key_constant!(NODE_TARGET, PW_KEY_NODE_TARGET,
    |                            ^^^^^^^^^^^^^^^^^^ help: a constant with a similar name exists: `PW_KEY_NODE_NAME`
    |
   ::: /build/source/build/src/release/build/pipewire-sys-2349f1bf3780854a/out/bindings.rs:5:8276
    |
5   | ... b"node.id\0" ; pub const PW_KEY_NODE_NAME : & [u8 ; 10usize] = b"node.name\0" ; pub const PW_KEY_NODE_NICK : & [u8 ; 10usize] = b"nod...
    |                    --------------------------------------------- similarly named constant `PW_KEY_NODE_NAME` defined here

For more information about this error, try `rustc --explain E0425`.
error: could not compile `pipewire` due to previous error
warning: build failed, waiting for other jobs to finish...
FAILED: src/helvum 
/nix/store/lljkbrqh1nkayprky3lrigj0fbxj35rv-coreutils-9.1/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/yga9pp0ir4g74p6fv37500pi1jif9gkb-cargo-1.66.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/helvum src/helvum
ninja: build stopped: subcommand failed.
error: build of '/nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv' on 'ssh://root@box.flokli.de' failed: builder for '/nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv' failed with exit code 1
error: builder for '/nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv' failed with exit code 1;
       last 10 log lines:
       >     |
       > 5   | ... b"node.id\0" ; pub const PW_KEY_NODE_NAME : & [u8 ; 10usize] = b"node.name\0" ; pub const PW_KEY_NODE_NICK : & [u8 ; 10usize] = b"nod...
       >     |                    --------------------------------------------- similarly named constant `PW_KEY_NODE_NAME` defined here
       >
       > For more information about this error, try `rustc --explain E0425`.
       > error: could not compile `pipewire` due to previous error
       > warning: build failed, waiting for other jobs to finish...
       > FAILED: src/helvum
       > /nix/store/lljkbrqh1nkayprky3lrigj0fbxj35rv-coreutils-9.1/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/yga9pp0ir4g74p6fv37500pi1jif9gkb-cargo-1.66.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/helvum src/helvum
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/l2b093mw5mvhqizkkh17yg7y4mylwdas-helvum-0.3.4.drv'.

```
