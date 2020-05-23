From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: apply --filter-policy=STRICT to modemmanager service
Date: Sat, 23 May 2020 23:15:13 +0000
Message-ID: <88725.rc429585200@nixpkgs.nixlore.dev>
In-Reply-To: <88725.patch.563a3f5a8128@nixpkgs.nixlore.dev>
References: <88725@nixpkgs.nixlore.dev> <88725.patch.563a3f5a8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88725#discussion_r429585200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -448,6 +448,10 @@ in {
>      };
>  
>      systemd.services.ModemManager.aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
> +    systemd.services.ModemManager.serviceConfig.ExecStart = [
> +      ""
> +      "${pkgs.modemmanager}/sbin/ModemManager --filter-policy=STRICT"

Can you add a comment here that we're overriding the upstream-provided unit file, and link to the issue (so we know when it's become a default and we can remove our local hack)
