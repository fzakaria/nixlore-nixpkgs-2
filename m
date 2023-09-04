From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mimir: add extraFlags option
Date: Mon, 04 Sep 2023 00:36:00 +0000
Message-ID: <253195.rc1314345052@nixpkgs.nixlore.dev>
In-Reply-To: <253195.rc1314330643@nixpkgs.nixlore.dev>
References: <253195@nixpkgs.nixlore.dev> <253195.rc1314330643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253195#discussion_r1314345052
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -32,11 +32,21 @@ in {
> [...]
> +      '';
> +    };
>    };
>  
>    config = mkIf cfg.enable {
>      # for mimirtool
> -    environment.systemPackages = [ pkgs.mimir ];
> +    environment.systemPackages = [ cfg.package ];

IMO it's fine to leave it in the same commit.
