From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Refactor default.nix
Date: Mon, 10 Jan 2022 20:57:49 +0000
Message-ID: <154052.rc781542806@nixpkgs.nixlore.dev>
In-Reply-To: <154052.rc780810541@nixpkgs.nixlore.dev>
References: <154052@nixpkgs.nixlore.dev> <154052.rc780810541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154052#discussion_r781542806
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -91,6 +92,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/idris-lang/Idris2";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ fabianhjr wchresta ];
> -    inherit (chez.meta) platforms;
> +    inherit (chez.meta) platforms badPlatforms;

The reasoning was that we work whenever chez works. If chez breaks, we break. But things with chez vs chez-racket complicate things, so I'll leave it as we have it today for now.
