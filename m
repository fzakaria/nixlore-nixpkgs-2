From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Thu, 15 Sep 2022 11:34:25 +0000
Message-ID: <191171.rc971871569@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc970848227@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc970848227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r971871569
X-GitHub-Login: Profpatsch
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

https://github.com/NixOS/nixpkgs/pull/180007

but @roberth didn’t like it
