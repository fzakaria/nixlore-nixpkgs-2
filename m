From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: drop lib.platforms.mesaPlatforms
Date: Sun, 28 May 2023 22:03:47 +0000
Message-ID: <234491.rc1208669128@nixpkgs.nixlore.dev>
In-Reply-To: <234491.patch.af7aa7a12a1b@nixpkgs.nixlore.dev>
References: <234491@nixpkgs.nixlore.dev> <234491.patch.af7aa7a12a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234491#discussion_r1208669128
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
> @@ -57,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = with licenses; [ /* modified bsd */ free mit gpl2Only ]; # For full details, see https://github.com/nigels-com/glew#copyright-and-licensing
>      pkgConfigModules = [ "glew" ];
> -    platforms = with platforms;
> -      if enableEGL then
> -        subtractLists darwin mesaPlatforms
> -      else
> -        mesaPlatforms;
> +    platforms = platforms.all;

Probably need to exclude the `enableEGL && stdenv.isDarwin` case.
