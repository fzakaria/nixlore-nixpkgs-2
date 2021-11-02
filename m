From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 17:06:20 +0000
Message-ID: <144197.rc741299958@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc741039389@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc741039389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r741299958
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -218,7 +218,9 @@ in rec {
>  
>    nix = nixStable;
>  
> -  nixStable = callPackage common (rec {
> +  nixStable = nix_2_4;
> +
> +  nix_2_3 = callPackage common (rec {

Well, 2.4 is the new stable nix, so I think `nixStable` should point to it.

You don't need any weird hacks to use `nix_2_3` though?
