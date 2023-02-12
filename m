From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:51:45 +0000
Message-ID: <209870.rc1103834864@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093820330@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093820330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103834864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -175,9 +191,18 @@ let
> [...]
> +          postFixup = (a.postFixup or "") + ''
> +            echo "--sysroot=${lib.getDev (getLibc prevStage)}" >> $out/nix-support/cc-cflags
> +          '';
> +        });
>  
> -        overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
> +        overrides = self: super: {
> +          inherit (prevStage) perl;  # only build perl *once*

This was a bug.  Thank you for noticing!  Fix is in 66f0a69cdba7ac416fc0840a98685602b6f1e92a
