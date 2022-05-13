From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 14:49:32 +0000
Message-ID: <172749.rc872484343@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc872475019@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc872475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r872484343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, readline
>  , compat ? false
>  , callPackage
> -, makeWrapper
> +, makeBinaryWrapper

> Please keep the input like it is and use an override to easily switch between the wrappers which are interchangeably.

I'm not sure we want to imply that changing back the `makeWrapper` implementation to the previous one is guaranteed to work. Changing the implementation here implies that we wish to support only this implementation and that we don't want to maintain compatibility with the old implementation.
