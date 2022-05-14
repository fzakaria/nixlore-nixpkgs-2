From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sat, 14 May 2022 13:05:53 +0000
Message-ID: <172749.rc872977809@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc872475019@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc872475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r872977809
X-GitHub-Login: teto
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

where should we find libtexpdf ? `nix-locate libtexpdf` returned no result for me, is it just because it's unpackaged ? 
As for the binary wrapper, seems like without it lua wrapping doesn't work on darwin in which case we could enable it everywhere as sandro advises. Alternatively if you want a quick merge, we can just do:
```
sile = callPackage ../tools/typesetting/sile {
    lua = lua5_4;
    makeWrapper = makeBinaryWrapper;
  };
 ```
