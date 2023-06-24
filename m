From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 19:21:45 +0000
Message-ID: <239622.rc1240925171@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240914100@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240914100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240925171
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

https://unix.stackexchange.com/a/149093

I think it's best to leave `EXIT INT TERM` as is it was before
