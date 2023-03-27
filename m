From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 19:58:45 +0000
Message-ID: <169116.rc1149731660@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148136738@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148136738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149731660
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

@oddlama whether or not the unit is stopped isn't the issue. The issue is whether it's stopped *before* `initrd-switch-root.target` is reached. When systemd isolates a unit, it *does* take the stop action on all units that aren't wanted by the unit being isolated, but that doesn't mean they'll be stopped *first*. They may end up being stopped after the unit being isolated has been started. But if there's any ordering at all between the stopping unit and the starting unit, then the stopping unit stopped first.
