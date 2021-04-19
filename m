From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua: support non-Darwin non-Linux OSes; clean up
Date: Mon, 19 Apr 2021 15:40:52 +0000
Message-ID: <119860.rc615960495@nixpkgs.nixlore.dev>
In-Reply-To: <119860.rc615947457@nixpkgs.nixlore.dev>
References: <119860@nixpkgs.nixlore.dev> <119860.rc615947457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119860#discussion_r615960495
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -29,28 +38,30 @@ self = stdenv.mkDerivation rec {
> [...]
> -    "PLAT=linux"
> -  ]) ++ (if stdenv.buildPlatform != stdenv.hostPlatform then [
> -    "CC=${stdenv.hostPlatform.config}-gcc"
> -    "RANLIB=${stdenv.hostPlatform.config}-ranlib"
> -  ] else [])
> -  ;
> +    "PLAT=${plat}"
> +    "CC=${stdenv.cc.targetPrefix}gcc"

Ah yes I think you're right.  Do we have any way of testing Darwin at the moment, since it doesn't seem to be working on OfBorg?
