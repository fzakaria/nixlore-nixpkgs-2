From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 10:36:35 +0000
Message-ID: <102537.rc519708225@nixpkgs.nixlore.dev>
In-Reply-To: <102537.rc519515886@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.rc519515886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519708225
X-GitHub-Login: dasJ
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

> The default mode is "enabled". In "enabled" mode, AppArmor mediation will be performed if AppArmor support is available in the kernel. If it is not available, dbus-daemon will start but AppArmor mediation will not occur. In "disabled" mode, AppArmor mediation is disabled. In "required" mode, AppArmor mediation will be enabled if AppArmor support is available, otherwise dbus-daemon will refuse to start.

I think that is okay as a default or am I wrong here?
