From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Wed, 01 Jun 2022 19:40:23 +0000
Message-ID: <175653.rc887235211@nixpkgs.nixlore.dev>
In-Reply-To: <175653.rc886309729@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.rc886309729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r887235211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -33,7 +33,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

IMO we don't need that comment. Half of the darwin packages are broken because of that and if that is fixed it probably needs manual fixes, anyway.
