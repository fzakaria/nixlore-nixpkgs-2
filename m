From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: pkgs.systemd -> config.systemd.package
Date: Thu, 05 May 2022 17:58:23 +0000
Message-ID: <171650.rc866175076@nixpkgs.nixlore.dev>
In-Reply-To: <171650.patch.57cd07f3a9d2@nixpkgs.nixlore.dev>
References: <171650@nixpkgs.nixlore.dev> <171650.patch.57cd07f3a9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171650#discussion_r866175076
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -226,10 +226,10 @@ in
>                ACTION=="add", SUBSYSTEM=="net", ENV{INTERFACE}=="${i}", TAG+="systemd", ENV{SYSTEMD_WANTS}+="supplicant-${replaceChars [" "] ["-"] iface}.service", TAG+="SUPPLICANT_ASSIGNED"''))}
>  
>            ${optionalString (hasAttr "WLAN" cfg) ''
> -            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="${pkgs.systemd}/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
> +            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="${config.systemd.package}/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"

These should be `/run/current-system/systemd/bin/systemctl`, rather than explicitly specifying a package.

See https://github.com/NixOS/nixpkgs/pull/88492 for why.
