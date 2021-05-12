From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arcanist: generate & install bash-completion
Date: Wed, 12 May 2021 19:13:36 +0000
Message-ID: <122596.rc631331401@nixpkgs.nixlore.dev>
In-Reply-To: <122596.rc631220438@nixpkgs.nixlore.dev>
References: <122596@nixpkgs.nixlore.dev> <122596.rc631220438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122596#discussion_r631331401
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
> @@ -29,26 +30,37 @@ stdenv.mkDerivation {
> [...]
>      substituteInPlace support/xhpast/Makefile \
>        --replace "-minline-all-stringops" ""
>    '';
>  
>    buildPhase = ''
> +    runHook preBuild
>      make cleanall -C support/xhpast
>      make xhpast -C support/xhpast

should I add those in this pull request, or would a separate cleanup change be better?
