From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 14 Sep 2022 13:56:10 +0000
Message-ID: <191171.rc970843715@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r970843715
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -56,7 +57,7 @@ let
>    hasNoMaintainers = attrs:
>      attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;
>  
> -  isMarkedBroken = attrs: attrs.meta.broken or false;
> +  isMarkedBroken = attrs: attrs.meta.broken;

This would break derivations of users with `checkMeta = false;`, please revert.
