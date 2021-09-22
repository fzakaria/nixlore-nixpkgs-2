From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Wed, 22 Sep 2021 04:48:36 +0000
Message-ID: <136095.rc713587652@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc712104893@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc712104893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r713587652
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -8,8 +8,18 @@ stdenv.mkDerivation rec {
> [...]
>    };
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ autoconf automake libtool freetype SDL libX11 ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoconf
> +    automake
> +    libtool

Seems to fail with
```
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: Entering directory '.'
autoreconf: configure.in: not using Gettext
autoreconf: running: aclocal --force 
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:11: error: automatic de-ANSI-fication support has been removed
./lib/autoconf/general.m4:2437: AC_FATAL is expanded from...
/nix/store/ppilclv3vx3vp6zgazcrdgbidd3xz47y-automake-1.16.3/share/aclocal-1.16/obsolete.m4:26: AM_C_PROTOTYPES is expanded from...
configure.in:11: the top level
autom4te: error: /nix/store/34fsscs8hfwjjgnswgzar1s9y1ybmzn2-gnum4-1.4.18/bin/m4 failed with exit status: 1
aclocal: error: /nix/store/mjpjsvxd36zi4vl9gm8mj9bnir8lzc28-autoconf-2.71/bin/autom4te failed with exit status: 1
