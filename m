From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 10:11:56 +0000
Message-ID: <252308.rc1310033806@nixpkgs.nixlore.dev>
In-Reply-To: <252308.rc1309984727@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev> <252308.rc1309984727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308#discussion_r1310033806
X-GitHub-Login: ghost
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

Well its just `iana-etc` and only `iana-etc` right now. If people want a package option I think that can be another PR.
