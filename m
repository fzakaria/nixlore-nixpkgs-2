From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{qt5ct,qt5}: add qt5ct as a possible value for qt5.platformTheme
Date: Tue, 05 Jul 2022 14:06:49 +0000
Message-ID: <180240.rc913841282@nixpkgs.nixlore.dev>
In-Reply-To: <180240.patch.47ba8cdcc709@nixpkgs.nixlore.dev>
References: <180240@nixpkgs.nixlore.dev> <180240.patch.47ba8cdcc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180240#discussion_r913841282
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -92,13 +103,19 @@ in
> [...]
>      environment.variables.QT_QPA_PLATFORMTHEME = cfg.platformTheme;
>  
> +    environment.systemPackages = packages;
> +
> +  }
> +  // (optionalAttrs (builtins.elem cfg.platformTheme ["qt5ct"]) {
> +
>      environment.variables.QT_STYLE_OVERRIDE = cfg.style;

Please use `lib.mkIf` instead.
