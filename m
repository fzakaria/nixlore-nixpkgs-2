From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: fix cross compilation, set strictDeps
Date: Fri, 31 Mar 2023 00:14:40 +0000
Message-ID: <223906.rc1153900675@nixpkgs.nixlore.dev>
In-Reply-To: <223906.rc1153702784@nixpkgs.nixlore.dev>
References: <223906@nixpkgs.nixlore.dev> <223906.rc1153702784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223906#discussion_r1153900675
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -49,6 +50,12 @@ stdenv.mkDerivation rec {
>      ./installed-tests-path.patch
>    ];
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ];

It is not *really* needed, as `meson` fallbacks find tools in `PATH` if `pkg-config` is not available (you can see that from build log). And `pkg-config` is indeed prefixed just as compilers do, and it does has a concept of targets.

Without `pkg-config`:
```
appstream-riscv64-unknown-linux-gnu> Found Pkg-config: NO
appstream-riscv64-unknown-linux-gnu> WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
appstream-riscv64-unknown-linux-gnu> Program glib-compile-resources found: YES (/nix/store/9kz6a8wqcfpdbwjzjniqqarghjn8cnls-glib-2.74.5-dev/bin/glib-compile-resources)
appstream-riscv64-unknown-linux-gnu> Program sed found: YES (/nix/store/hdq087rhq35fl5d5p6pw2m7hr2ib0f4h-gnused-4.9/bin/sed)
appstream-riscv64-unknown-linux-gnu> Dependency gobject-introspection-1.0 found: YES 1.74.0 (cached)
appstream-riscv64-unknown-linux-gnu> Did not find CMake 'cmake'
appstream-riscv64-unknown-linux-gnu> Found CMake: NO
appstream-riscv64-unknown-linux-gnu> Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig and cmake)
appstream-riscv64-unknown-linux-gnu> Program g-ir-scanner found: YES (/nix/store/al3kv3sc11015pij5d9ijygmhlghjb5z-gobject-introspection-wrapped-1.74.0-dev/bin/g-ir-scanner)
appstream-riscv64-unknown-linux-gnu> Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig and cmake)
appstream-riscv64-unknown-linux-gnu> Program g-ir-compiler found: YES (/nix/store/al3kv3sc11015pij5d9ijygmhlghjb5z-gobject-introspection-wrapped-1.74.0-dev/bin/g-ir-compiler)
```

With `pkg-config`:
```
appstream-riscv64-unknown-linux-gnu> Found pkg-config: /nix/store/z2xdp10ai56v32p9hr375rqvbln95snj-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
appstream-riscv64-unknown-linux-gnu> Program glib-compile-resources found: YES (/nix/store/9kz6a8wqcfpdbwjzjniqqarghjn8cnls-glib-2.74.5-dev/bin/glib-compile-resources)
appstream-riscv64-unknown-linux-gnu> Program sed found: YES (/nix/store/hdq087rhq35fl5d5p6pw2m7hr2ib0f4h-gnused-4.9/bin/sed)
appstream-riscv64-unknown-linux-gnu> Dependency gobject-introspection-1.0 found: YES 1.74.0 (cached)
appstream-riscv64-unknown-linux-gnu> Build-time dependency gobject-introspection-1.0 found: YES 1.74.0
appstream-riscv64-unknown-linux-gnu> Program g-ir-scanner found: YES (/nix/store/al3kv3sc11015pij5d9ijygmhlghjb5z-gobject-introspection-wrapped-1.74.0-dev/bin/g-ir-scanner)
appstream-riscv64-unknown-linux-gnu> Dependency gobject-introspection-1.0 found: YES 1.74.0 (cached)
appstream-riscv64-unknown-linux-gnu> Program g-ir-compiler found: YES (/nix/store/al3kv3sc11015pij5d9ijygmhlghjb5z-gobject-introspection-wrapped-1.74.0-dev/bin/g-ir-compiler)
```
