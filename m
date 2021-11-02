From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 20:51:47 +0000
Message-ID: <144197.rc741453281@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc741039389@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc741039389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r741453281
X-GitHub-Login: Atemu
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

The problem is using the `nix_2_3` package name in a config that's used for both 21.05 and 21.11. I'd have to create a workaround for 21.05.

I guess an overlay would solved this but better do this upstream.
