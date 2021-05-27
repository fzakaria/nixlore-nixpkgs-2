From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: 1.1.3 -> 1.2.1
Date: Thu, 27 May 2021 22:25:13 +0000
Message-ID: <124222.c849981546@nixpkgs.nixlore.dev>
In-Reply-To: <124222@nixpkgs.nixlore.dev>
References: <124222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124222#issuecomment-849981546
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't done anything with ARM at all, so all new to me.

I tried the following command:
```
nix-build -A pkgsCross.aarch64-multiplatform.kooha
```

Which results in this output:
```
The Meson build system
Version: 0.57.1
Source dir: /build/atk-2.36.0
Build dir: /build/atk-2.36.0/build
Build type: cross build
Project name: atk
Project version: 2.36.0
C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 9.3.0 "aarch64-unknown-linux-gnu-gcc (GCC) 9.3.0")
C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.35.1
Compiler for language c for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Compiler for C supports arguments -fvisibility=hidden: YES
Compiler for C supports link arguments -Wl,-Bsymbolic: YES
Compiler for C supports link arguments -Wl,-z,relro: YES
Compiler for C supports link arguments -Wl,-z,now: YES
Checking for function "bind_textdomain_codeset" : YES
Found pkg-config: /nix/store/bh0j2ww5hr7mgkbvq39hrki0crwvjbfb-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.68.2
Run-time dependency gobject-2.0 found: YES 2.68.2
Configuring config.h using configuration
atk/meson.build:161: WARNING: Keyword argument "requires" defined multiple times.
WARNING: This will be an error in future Meson releases.
Configuring atkversion.h using configuration
Did not find pkg-config by name 'pkg-config'
Found Pkg-config: NO
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Program glib-genmarshal found: YES (/nix/store/d9zs9xg86lhqjqni0v8h2ibdrjb57fn4-glib-2.68.2-dev/bin/glib-genmarshal)
Program glib-mkenums found: YES (/nix/store/d9zs9xg86lhqjqni0v8h2ibdrjb57fn4-glib-2.68.2-dev/bin/glib-mkenums)
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gobject-introspection-1.0 found: NO

atk/meson.build:138:2: ERROR: Pkg-config binary for machine MachineChoice.BUILD not found. Giving up.

A full log can be found at /build/atk-2.36.0/build/meson-logs/meson-log.txt
builder for '/nix/store/hzj8d8j5aqldybmvc525kfdkl7rgma99-atk-2.36.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
building '/nix/store/p775jyph8r9aq0wy9n6wyvmjqx8irc9s-boehm-gc-aarch64-unknown-linux-gnu-8.0.4.drv'...
cannot build derivation '/nix/store/cvls928r9hmycsalh3cmjx28k6jiw2q7-gtk+-aarch64-unknown-linux-gnu-2.24.32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/31vlp7i29ii1hnhf3awand6qihi1809f-gtk+3-aarch64-unknown-linux-gnu-3.24.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/20hrv09d2ad8vvwbkhzg4f6i3828wj11-gssdp-aarch64-unknown-linux-gnu-1.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rj7z8g4ji0px9xsw7b6y83vgzk36a58v-lv2-aarch64-unknown-linux-gnu-1.18.2.drv': 1 dependencies couldn't be built
building '/nix/store/8903yhlgr7qk7yp2ml9p9mks8madlk62-catalog-legacy-uris.patch.drv'...
cannot build derivation '/nix/store/mm9ycrv9748xgm6xdpc7jzad7mrjad24-gst-plugins-bad-aarch64-unknown-linux-gnu-1.18.2.drv': 1 dependencies couldn't be built
building '/nix/store/llg872956hc9k4qkvamh5nv4dr4ivi20-cdparanoia-III-10.2-aarch64-unknown-linux-gnu.drv'...
cannot build derivation '/nix/store/2wqv7cdr1wa1fcysh15hgcqcs0bw733f-gtk4-aarch64-unknown-linux-gnu-4.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2zd32zj5vg80bw0gbsl42911ny2ah5lf-kooha-1.2.1-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2zd32zj5vg80bw0gbsl42911ny2ah5lf-kooha-1.2.1-aarch64-unknown-linux-gnu.drv' failed
```

I'll try to see if I can figure it out, but if anyone has any advice or tips please feel free to help!
