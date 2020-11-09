From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 02:01:22 +0000
Message-ID: <102537.rc519516139@nixpkgs.nixlore.dev>
In-Reply-To: <102537.patch.e5e9887e38da@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.patch.e5e9887e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519516139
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

Those selections don't make the clearest sense to me, like two booleans and a string? I'd be better if they were all the same type, can we just make this `enabled` `disabled` `required` directly and then use those values directly? I think it's simpler and feels clearer anyways.
