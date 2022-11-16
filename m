From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Wed, 16 Nov 2022 16:15:55 +0000
Message-ID: <122547.rc1024217743@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#discussion_r1024217743
X-GitHub-Login: jtojnar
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

I do not feel very good about `mkDefault` for a critical dependency like this. But I am not sure how else to implement this other than with `services.dbus.implementation = lib.mkOption { type = lib.mkEnum [ "dbus" "dbus-broker" ]; }`  which is not particularly nice either. So do not take this as NAK.
