From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 25 Mar 2023 00:06:02 +0000
Message-ID: <169116.rc1148153779@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148136738@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148136738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1148153779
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

Are you certain? The [man page](https://www.freedesktop.org/software/systemd/man/systemctl.html#isolate%20UNIT) explicitly states that _all_ other services are stopped unless they have `IgnoreOnIsolate=yes`. nixos-flush-networkd is also not part of the new target after switching, so stopping should occur. I don't see where an ordering would be required for that to hold?
