From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Thu, 17 Nov 2022 00:56:20 +0000
Message-ID: <122547.rc1024652061@nixpkgs.nixlore.dev>
In-Reply-To: <122547.rc1024217743@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev> <122547.rc1024217743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#discussion_r1024652061
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -520,7 +520,7 @@ in
>        "systemd/system-shutdown" = { source = hooks "shutdown" cfg.shutdown; };
>      });
>  
> -    services.dbus.enable = true;
> +    services.dbus.enable = mkDefault true;

Good remark
An alternative would be `services.dbus.broker = true`, or maybe even `services.dbus.broker.enable = true` to allow for potential broker-specific options under `services.dbus.broker` (which I'm not sure will ever be needed).
However these look like they enable something in the existing dbus daemon rather than replace it entirely, so `services.dbus.implementation = "dbus-broker"` as you suggested makes more sense to me.
