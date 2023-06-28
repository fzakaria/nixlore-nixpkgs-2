From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 28 Jun 2023 17:23:58 +0000
Message-ID: <231951.rc1245542450@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1245542450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -302,9 +379,37 @@ in {
>        })
>      ];
>  
> -    system = {
> -      build.installBootLoader = finalSystemdBootBuilder;
> +    systemd.services.fwupd = lib.mkIf (config.services.fwupd.enable && cfg.secureBoot.enable) {

We have this condition at least 3 times, lets put it onto a variable into a let
