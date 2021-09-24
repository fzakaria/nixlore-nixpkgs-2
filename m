From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Fri, 24 Sep 2021 17:16:23 +0000
Message-ID: <134618.rc715781105@nixpkgs.nixlore.dev>
In-Reply-To: <134618.rc715766034@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.rc715766034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r715781105
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -68,14 +74,27 @@ let
>        wantedBy = [ "multi-user.target" ];
>        stopIfChanged = false;
>  
> -      path = [ package ];
> +      path = [ package pkgs.gawk ];
> +      serviceConfig.RuntimeDirectory = "wpa_supplicant";
> +      serviceConfig.EnvironmentFile = mkIf (cfg.environmentFile != null)
> +        (builtins.toPath cfg.environmentFile);

Good question: I think I mean to write `toString`, in case `environmentFile` is a path, to avoid pulling it into the Nix store.
