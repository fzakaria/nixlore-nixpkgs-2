From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 17:37:40 +0000
Message-ID: <243595.rc1265691705@nixpkgs.nixlore.dev>
In-Reply-To: <243595.rc1264748712@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.rc1264748712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1265691705
X-GitHub-Login: emilazy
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

According to https://www.airs.com/blog/archives/120 the behaviour should only differ on (irrelevant to us) non-wrapping architectures, and `-fno-strict-overflow` may optimize better without changing behaviour. However, that was in 2008; the example yields identical object code with GCC 13. I struggle to think of what a substantive difference would be on the architectures we support. Perhaps `-fno-strict-overflow` is better as it conveys our hardening intent of "don't blow up the world if it happens, but overflow is still UB and a program bug". I hope someone who is more knowledgeable about GCC can chime in.
