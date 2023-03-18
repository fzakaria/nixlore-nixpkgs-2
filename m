From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Sat, 18 Mar 2023 07:51:39 +0000
Message-ID: <221547.c1474764457@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1474764457
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @alyssais ,

I'm trying to build this PR on x86_64-linux, but meson fails with a glib dependency check:

```
Program bison found: YES 3.8.2 (/nix/store/bnmskrxrr0xc1plz2j2nhkj9y3apdw8g-bison-3.8.2/bin/bison)
Pkg-config binary for 0 is not cached.
Pkg-config binary missing from cross or native file, or env var undefined.
Trying a default Pkg-config fallback at pkg-config
Found pkg-config: /nix/store/nrvfp0fr57mhspxary3qa90xwhsvvwh7-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Determining dependency 'glib-2.0' with pkg-config executable '/nix/store/nrvfp0fr57mhspxary3qa90xwhsvvwh7-pkg-config-wrapper-0.29.2/bin/pkg-config'
env[PKG_CONFIG_PATH]: 
env[PKG_CONFIG]: pkg-config
Called `/nix/store/nrvfp0fr57mhspxary3qa90xwhsvvwh7-pkg-config-wrapper-0.29.2/bin/pkg-config --modversion glib-2.0` -> 1

CMake binary for 0 is not cached
CMake binary missing from cross or native file, or env var undefined.
Trying a default CMake fallback at cmake
Did not find CMake 'cmake'
Found CMake: NO
Dependency lookup for glib-2.0 with method 'cmake' failed: CMake binary for machine 0 not found. Giving up.
Build-time dependency glib-2.0 found: NO (tried pkgconfig)

../target/hexagon/meson.build:191:4: ERROR: Dependency "glib-2.0" not found, tried pkgconfig
```

Have you encountered this issue on your side? I tried adding `glib` directly to `nativeBuildInputs`, but the issue still occurs.

Adding the `cmake` dependency it is complaining about makes the build fail earlier because it seems to be trying to use cmake instead of meson:

```
CMake Error: The source directory "/build/qemu-8.0.0-rc0" does not appear to contain CMakeLists.txt.
```
