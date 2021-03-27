From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logstash: Use jre11 instead of unsupported jre15 default
Date: Sat, 27 Mar 2021 01:16:56 +0000
Message-ID: <116936.rc602648675@nixpkgs.nixlore.dev>
In-Reply-To: <116936.patch.9011d5975855@nixpkgs.nixlore.dev>
References: <116936@nixpkgs.nixlore.dev> <116936.patch.9011d5975855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116936#discussion_r602648675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
> @@ -3,12 +3,13 @@
> [...]
> +, nixosTests
>  , jre
>  }:
>  
>  with lib;
>  
> -stdenv.mkDerivation rec {
> +let this = stdenv.mkDerivation rec {

I am not sure why we need the let in here. Do I miss something?
