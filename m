From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mimir: add extraFlags option
Date: Sun, 03 Sep 2023 23:07:06 +0000
Message-ID: <253195.rc1314330643@nixpkgs.nixlore.dev>
In-Reply-To: <253195.patch.64ee23d83da2@nixpkgs.nixlore.dev>
References: <253195@nixpkgs.nixlore.dev> <253195.patch.64ee23d83da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253195#discussion_r1314330643
X-GitHub-Login: tilpner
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

This was forgotten to adjust in 3cb385953bcdd0dc8676efd5dd28c520457ca549, and probably doesn't warrant a separate PR (but perhaps a separate commit?)
