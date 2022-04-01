From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 10:08:56 +0000
Message-ID: <166537.rc840434216@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840019038@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840019038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840434216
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

You can either try to match the exactly change in `staging` (this may or may not work), or rebase your PR based on `staging` (this is safer however it also means your PR will only go to `master` on the next `staging` merge).
