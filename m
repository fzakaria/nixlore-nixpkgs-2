From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: fix build
Date: Wed, 20 Jul 2022 15:52:52 +0000
Message-ID: <182211.rc925779220@nixpkgs.nixlore.dev>
In-Reply-To: <182211.patch.f9b5d5dcbf84@nixpkgs.nixlore.dev>
References: <182211@nixpkgs.nixlore.dev> <182211.patch.f9b5d5dcbf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182211#discussion_r925779220
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -30,7 +30,9 @@ let
>      hardeningDisable = [ "strictoverflow" ];
>  
>      preConfigure = ''
> +      export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
>        dotnetVersion="$(${dotnet-sdk}/bin/dotnet --list-runtimes | grep -Po '^Microsoft.NETCore.App \K.*?(?= )')"
> +

This whitespace change seems unrelated to the PR itself, but I don't have a problem with it.
