From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 12:28:14 +0000
Message-ID: <166537.rc840537415@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840019038@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840019038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840537415
X-GitHub-Login: tricktron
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

I cherry-picked the commit on staging so I think we should be good to go.
