From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 14 Sep 2022 13:59:39 +0000
Message-ID: <191171.rc970848227@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r970848227
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -299,7 +300,7 @@ let
>  
>    checkMetaAttr = k: v:
>      if metaTypes?${k} then
> -      if metaTypes.${k}.check v then null else "key '${k}' has a value ${toString v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"
> +      if metaTypes.${k}.check v then null else "key '${k}' has a value of invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"

We can use `generators.toPretty` here probably.
