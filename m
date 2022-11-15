From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add package option
Date: Tue, 15 Nov 2022 15:12:24 +0000
Message-ID: <196773.rc1022916093@nixpkgs.nixlore.dev>
In-Reply-To: <196773.patch.e8856a00da3d@nixpkgs.nixlore.dev>
References: <196773@nixpkgs.nixlore.dev> <196773.patch.e8856a00da3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196773#discussion_r1022916093
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,17 +4,31 @@ with lib;
> [...]
> +      default     = pkgs.steam.override {
> +        extraLibraries = pkgs: with config.hardware.opengl;
> +          if pkgs.hostPlatform.is64bit
> +          then [ package ] ++ extraPackages
> +          else [ package32 ] ++ extraPackages32;
> +      };
> +      defaultText = literalExpression ''
> +        pkgs.steam.override {

does it make sense for the user to disable this overrride? otherwise we could apply it by default afterwards. (so the user only has to specify steam.package = customsteam; and the module will handle the opengl override)
