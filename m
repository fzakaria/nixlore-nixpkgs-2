From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 21:09:13 +0000
Message-ID: <166537.rc840019038@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840019038
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -86,7 +81,7 @@ let
>        zlib
>      ];
>  
> -    nativeBuildInputs = [ unzip perl autoPatchelfHook makeWrapper ];
> +    nativeBuildInputs = [ unzip perl makeWrapper ] ++ lib.optional stdenv.isLinux [ autoPatchelfHook ];

This will cause a conflict when `staging` is merged with `master`: https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix#L90
