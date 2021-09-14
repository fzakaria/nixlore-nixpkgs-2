From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 14 Sep 2021 16:31:11 +0000
Message-ID: <137601.rc708444062@nixpkgs.nixlore.dev>
In-Reply-To: <137601.rc706970659@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.rc706970659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r708444062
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

Removed this line.
