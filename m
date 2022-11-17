From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Thu, 17 Nov 2022 14:00:59 +0000
Message-ID: <122547.rc1025231312@nixpkgs.nixlore.dev>
In-Reply-To: <122547.rc1024217743@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev> <122547.rc1024217743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#discussion_r1025231312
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

And `mkIf cfg.enable` can now be moved to wrap the entire config:
```nix
  config = mkIf cfg.enable (mkMerge [
    {
      …
    }

    (mkIf (cfg.implementation == "dbus") {
      …
    })

    (mkIf (cfg.implementation == "dbus-broker") {
      …
    })
  ]);
```
