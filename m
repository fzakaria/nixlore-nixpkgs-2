From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 24 Mar 2023 23:12:33 +0000
Message-ID: <169116.rc1148136738@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1148136738
X-GitHub-Login: ElvishJerricco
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

It's *possible* we should have an ordering between this service and `initrd-switch-root.target`. When there's any ordering at all between two units, and a transaction requires one to be stopped and the other to be started (such as `systemctl isolate initrd-switch-root.target`), the stopping units are always stopped before the starting units are started, regardless of the ordering. But that's only true if there's an ordering between them, again regardless of the ordering. With no ordering at all, the stopping and starting may be simultaneous, which *I think* is bad in this case?
