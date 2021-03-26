From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 26 Mar 2021 10:09:22 +0000
Message-ID: <117646.rc602159389@nixpkgs.nixlore.dev>
In-Reply-To: <117646.rc602114825@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev> <117646.rc602114825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#discussion_r602159389
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +# the original developer used a non-standard method of specifying .gitmodules.
> +# https://github.com/nullgemm/ly/pull/279
>  
>  stdenv.mkDerivation rec {
>    pname = "ly";
> -  version = "0.2.1";
> +
> +  hardeningDisable = [ "all" ];

I tried, though I could not figure it out. This package is simply insecure, the intention as stated is to have @darthpjb rewrite this such that `hardeningDisable` is not required at all.
