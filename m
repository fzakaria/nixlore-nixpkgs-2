From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Thu, 15 Sep 2022 12:22:44 +0000
Message-ID: <191171.rc971917405@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc970848227@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc970848227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r971917405
X-GitHub-Login: roberth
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

@Profpatsch My only dislike is that it adds too many parentheses. Those can be reduced a lot by implementing a few rules. I'll be happy to review it again if you or anyone improves it.
