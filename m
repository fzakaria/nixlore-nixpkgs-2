From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Mon, 13 Sep 2021 02:50:13 +0000
Message-ID: <137601.rc706970659@nixpkgs.nixlore.dev>
In-Reply-To: <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r706970659
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -133,6 +134,10 @@ stdenv.mkDerivation ({
>        # nscd needs libgcc, and we don't want it dynamically linked
>        # because we don't want it to depend on bootstrap-tools libs.
>        echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
> +
> +      # https://github.com/NixOS/nixpkgs/issues/124401
> +      substituteInPlace resolv/netdb.h \
> +            --replace /etc/protocols ${netbase}/etc/protocols

Debugged the build and here was the output:

```
#define _PATH_NETWORKS          "/etc/networks"
#define _PATH_NSSWITCH_CONF     "/etc/nsswitch.conf"
#define _PATH_PROTOCOLS         "/nix/store/5bx3ljs16wvm94v04mrl1ydpgy4y8500-netbase-v6.3/etc/protocols"
#define _PATH_SERVICES          "/etc/services"
```
