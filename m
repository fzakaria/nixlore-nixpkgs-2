From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:58:10 +0000
Message-ID: <209870.rc1093820330@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093820330
X-GitHub-Login: trofi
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

Why `perl` is propagated here? Most of packages are propagated explicitly in each stage definition.
