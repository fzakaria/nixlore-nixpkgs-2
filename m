From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 09:34:37 +0000
Message-ID: <252308.rc1309984727@nixpkgs.nixlore.dev>
In-Reply-To: <252308.patch.6db249d73a91@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev> <252308.patch.6db249d73a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308#discussion_r1309984727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -190,7 +251,10 @@ in
>  
>      environment.etc =
>        { # /etc/services: TCP/UDP port assignments.
> -        services.source = pkgs.iana-etc + "/etc/services";
> +        services.source =
> +          if cfg.services == {}
> +          then "${pkgs.iana-etc}/etc/services"

There should really be a package option for iana-etc because it triggeres a rebuild for go and a bunch of python things.
