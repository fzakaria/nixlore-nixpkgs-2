From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 17:28:12 +0000
Message-ID: <243595.rc1265683208@nixpkgs.nixlore.dev>
In-Reply-To: <243595.rc1264748712@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.rc1264748712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1265683208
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

Good question. I traced the genesis of this back to https://github.com/NixOS/nixpkgs/issues/7220 and committed in https://github.com/NixOS/nixpkgs/commit/954e9903adc837c201a7bd70eede50d874aadbf6, so let's ask for some opinions from folks involved.

/cc @thoughtpolice @vcunat @fpletz WDYT?
