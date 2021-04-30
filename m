From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Fri, 30 Apr 2021 18:13:05 +0000
Message-ID: <120529.rc624072102@nixpkgs.nixlore.dev>
In-Reply-To: <120529.rc624051050@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev> <120529.rc624051050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#discussion_r624072102
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zigbee2mqtt.nix b/nixos/modules/services/misc/zigbee2mqtt.nix
> @@ -5,26 +5,8 @@ with lib;
> [...]
> -    mqtt = {
> -      base_topic = "zigbee2mqtt";
> -      server = "mqtt://localhost:1883";
> -    };
> -    serial.port = "/dev/ttyACM0";
> -    # put device configuration into separate file because configuration.yaml
> -    # is copied from the store on startup
> -    devices = "devices.yaml";

Reading `systemd.exec(5)` and using `systemd-analyze security zigbee2mqtt` as well as `systemd-analyze syscall-filter` and `systemctl show zigbee2mqtt.service` for seeing the actual resulting unit.

The `/dev/serial` issue I debugged by using a small `writeShellScript` in ExecStartPre.
