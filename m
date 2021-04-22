From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:27:33 +0000
Message-ID: <119922.rc618779948@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618757489@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618757489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618779948
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -115,30 +135,33 @@ let
> [...]
>        runHook postInstall
>      '';
> -    extraPaths = [ make.src ] ++ make.extraPaths;
> +    extraPaths = with self; [ make.src ] ++ make.extraPaths;
>    };
>  
> -  compat = if stdenv.hostPlatform.isNetBSD then stdenv else mkDerivation rec {
> +  compat = if stdenvNoCC.hostPlatform.isNetBSD then stdenvNoCC else mkDerivation (let

I will do this less sneakily than how it was before.
