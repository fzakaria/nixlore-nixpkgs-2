From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 21:02:55 +0000
Message-ID: <169116.rc1149788408@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148136738@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148136738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149788408
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2077,6 +2077,26 @@ let
>        ];
>        kernelModules = [ "af_packet" ];
>  
> +      systemd.services.nixos-flush-networkd = mkIf config.boot.initrd.network.flushBeforeStage2 {
> +        description = "Flush Network Configuration";
> +        wantedBy = ["initrd.target"];
> +        after = ["systemd-networkd.service" "dbus.socket" "dbus.service"];

I see. So i dug a little deeper and it seems you are absolutely right, this would execute in parallel if no explicit dependencies are defined. There's a systemd issue about a related topic which [talks about this a bit in (this + following comment)](https://github.com/systemd/systemd/issues/3436#issuecomment-224503276). Not sure whether we should also think about the `DefaultDependencies=no` stuff mentioned there, but from what I read adding an order would definitely be a good idea.
