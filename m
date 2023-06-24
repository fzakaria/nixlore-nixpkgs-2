From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:56:34 +0000
Message-ID: <239622.rc1240918793@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240914100@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240914100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240918793
X-GitHub-Login: corngood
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

Oops.  That was a merge error and definitely shouldn't have been in that commit.

I'll take it out.  However, I do believe that `INT` and `TERM` are redundant in bash when you handle `EXIT`.
