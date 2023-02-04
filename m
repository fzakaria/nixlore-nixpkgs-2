From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Sat, 04 Feb 2023 01:38:25 +0000
Message-ID: <213482.rc1096446664@nixpkgs.nixlore.dev>
In-Reply-To: <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev> <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#discussion_r1096446664
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -139,7 +153,7 @@ in {
>      fonts.enableDefaultFonts = mkDefault true;
>      programs.dconf.enable = mkDefault true;
>      # To make a Sway session available if a display manager like SDDM is enabled:
> -    services.xserver.displayManager.sessionPackages = [ swayPackage ];
> +    services.xserver.displayManager.sessionPackages = optional (cfg.package != null) [ cfg.package ];

Same issue here. You can catch these by fiddling with `nixos/tests/sway.nix`
