From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:25:57 +0000
Message-ID: <239622.rc1240914100@nixpkgs.nixlore.dev>
In-Reply-To: <239622.patch.afe26f5f1ddb@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.patch.afe26f5f1ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240914100
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -230,7 +236,7 @@ stdenvNoCC.mkDerivation (args // {
>              fi
>          }
>  
> -        trap exitTrap EXIT INT TERM
> +        trap exitTrap EXIT

Why change this? This will cause tmp dir to not get cleaned up if the script exits with an error.
