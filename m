From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 18:09:35 +0000
Message-ID: <214906.rc1714191224@nixpkgs.nixlore.dev>
In-Reply-To: <214906.rc1714162689@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.rc1714162689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714191224
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  depsBuildBuild = [ pkg-config ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja
> +  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) wayland-scanner;

It is necessary, as it fails to otherwise fails to find `wayland-scanner` for host:

```
Run-time dependency expat found: YES 2.6.2
Run-time dependency libxml-2.0 found: YES 2.13.3
Program embed.py found: YES (/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3.12 /build/wayland-1.23.0/src/embed.py)
Found pkg-config: YES (/nix/store/blb1ci2nwrmgzb3g1xl4mvqpwkhm3s3b-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency wayland-scanner found: NO (tried pkgconfig)

src/meson.build:84:15: ERROR: Dependency "wayland-scanner" not found, tried pkgconfig

A full log can be found at /build/wayland-1.23.0/build/meson-logs/meson-log.txt
error: build of '/nix/store/v16pnil9wkd1hhvrfp7n6sbgl86000ms-wayland-scanner-aarch64-unknown-linux-gnu-1.23.0.drv' on 'ssh://root@ws.my.flokli.io' failed: builder for '/nix/store/v16pnil9wkd1hhvrfp7n6sbgl86000ms-wayland-scanner-aarch64-unknown-linux-gnu-1.23.0.drv' failed with exit code 1
```
