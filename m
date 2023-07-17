From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 17:10:48 +0000
Message-ID: <243595.rc1265664759@nixpkgs.nixlore.dev>
In-Reply-To: <243595.rc1264748712@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.rc1264748712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1265664759
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -327,9 +327,13 @@ stdenv.mkDerivation {
>      ++ lib.optional (cc.langFortran or false) ./fortran-hook.sh;
>  
>    postFixup =
> +    ''
> +      export isClang=${if isClang then "true" else "false"}

Whoa, that's cool. I've changed it to use that now. (When `isClang` is false, it ends up yielding `((   ))` but that still evaluates to false.) Thanks!
