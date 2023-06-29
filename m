From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Thu, 29 Jun 2023 11:27:36 +0000
Message-ID: <231951.rc1246492713@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1245543935@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1245543935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1246492713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -271,6 +331,23 @@ in {
>          }
>        ]) (builtins.attrNames cfg.extraFiles);
>  
> +    warnings = lib.optional cfg.secureBoot.enable

No, this is super annoying and I don't want to patch this out out of tree like I already did with the secureboot warning. Maybe do the setting internal so that only people that know, know how to disable it but showing a none actionable warning for every rebuild is just annoying.
