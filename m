From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Fri, 24 Sep 2021 16:51:27 +0000
Message-ID: <134618.rc715766034@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r715766034
X-GitHub-Login: ncfavier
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

`toPath` is [deprecated](https://nixos.org/manual/nix/stable/#builtin-toPath)
