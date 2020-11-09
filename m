From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 11:19:44 +0000
Message-ID: <102537.rc519733676@nixpkgs.nixlore.dev>
In-Reply-To: <102537.rc519515886@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.rc519515886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519733676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -51,6 +54,12 @@ in
>          '';
>        };
>  
> +      apparmor = mkOption {
> +        type = types.enum [ true false "required" ];
> +        description = "AppArmor mode for dbus";
> +        default = true;

Interesting, we should for sure put that in the commit and code with some sort of link to the docs.
If we choose the default `enabled`, it will be the easiest for apparmor and non-apparmor users. If the support is in the kernel then it's on, which means that apparmor users don't have to switch a dbus option in configuration.nix. However, I don't see the apparmor module ~putting support into the kernel~, from this line it shows me that the kernel already has it and just needs a kernel parameter https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/apparmor.nix#L32. I would think that apparmor support in the kernel would also implicate checking for that kernel parameter (along with other things), but I would like to at least check the startup is "as expected" without the apparmor module enabled.
