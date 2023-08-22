From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: allow enabling and disabling features
Date: Tue, 22 Aug 2023 16:20:10 +0000
Message-ID: <239240.rc1301891772@nixpkgs.nixlore.dev>
In-Reply-To: <239240.rc1239098177@nixpkgs.nixlore.dev>
References: <239240@nixpkgs.nixlore.dev> <239240.rc1239098177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239240#discussion_r1301891772
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -6,12 +6,14 @@
> [...]
>  , confFile ? null
>  , plugins ? [ ]
> +, features ? [ ]
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  featureSubcommand = if builtins.length features > 0 then "--features=" + (lib.concatStringsSep "," features) else "";

I changed it a bit in the direction you recommended, although not completely. Also added the possibility to disable standard features
