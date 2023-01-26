From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: fix build without x11 support
Date: Thu, 26 Jan 2023 05:04:17 +0000
Message-ID: <212465.rc1087442348@nixpkgs.nixlore.dev>
In-Reply-To: <212465.rc1087248192@nixpkgs.nixlore.dev>
References: <212465@nixpkgs.nixlore.dev> <212465.rc1087248192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212465#discussion_r1087442348
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
> @@ -50,8 +50,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dtests=${if doCheck then "true" else "false"}"
> +    "-Degl=${if x11Support then "yes" else "no"}"

Error build:
```
error: builder for '/nix/store/in91ysgjbxvb5sjr5zlm9yz5xvbnq9bb-libepoxy-1.5.10.drv' failed with exit code 1;
       last 10 log lines:
       > meson flags: --buildtype=plain         --libdir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/lib --libexecdir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/libexec         --bindir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/bin --sbindir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/sbin         --includedir=/nix/store/5kqppr8hkn4ha0mmhcl35rrchv9x8bs1-libepoxy-1.5.10-dev/include         --mandir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/share/man --infodir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/share/info         --localedir=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/c97zz6vi7l8r5g657h2f9dvd1m5jbp5p-libepoxy-1.5.10 -Dtests=true -Dglx=yes -Degl=true
       > The Meson build system
       > Version: 0.64.1
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       >
       > meson.build:1:0: ERROR: Value "true" (of type "string") for combo option "Enable EGL support" is not one of the choices. Possible choices are (as string): "auto", "yes", "no".
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/in91ysgjbxvb5sjr5zlm9yz5xvbnq9bb-libepoxy-1.5.10.drv'.
```
