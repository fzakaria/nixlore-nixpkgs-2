From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add package option
Date: Tue, 15 Nov 2022 21:41:03 +0000
Message-ID: <196773.rc1023285108@nixpkgs.nixlore.dev>
In-Reply-To: <196773.rc1022916093@nixpkgs.nixlore.dev>
References: <196773@nixpkgs.nixlore.dev> <196773.rc1022916093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196773#discussion_r1023285108
X-GitHub-Login: bobvanderlinden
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

I can imagine that you'd like to override which kind of opengl library steam should use compared to the rest of the system. I don't have any practical use-case atm, but something like having a beta version of a vulkan driver for steam vs a stable one for the rest of the system. I'm just making this up, but it does seem viable.
