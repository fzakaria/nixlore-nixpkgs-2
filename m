From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: fix build with clang
Date: Wed, 25 Nov 2020 20:06:38 +0000
Message-ID: <104925.rc530617078@nixpkgs.nixlore.dev>
In-Reply-To: <104925.patch.79698482665d@nixpkgs.nixlore.dev>
References: <104925@nixpkgs.nixlore.dev> <104925.patch.79698482665d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104925#discussion_r530617078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfaketime/default.nix b/pkgs/development/libraries/libfaketime/default.nix
> @@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
>    PREFIX = placeholder "out";
>    LIBDIRNAME = "/lib";
>  
> -  NIX_CFLAGS_COMPILE = "-Wno-error=cast-function-type -Wno-error=format-truncation";
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=cast-function-type -Wno-error=format-truncation";

```suggestion
  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=cast-function-type -Wno-error=format-truncation";
```
