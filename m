From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 10:19:44 +0000
Message-ID: <168510.rc853972283@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853972283
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
> @@ -44,6 +45,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace ./src/scripts/create_ap.service \
>        --replace "/usr/bin/create_ap" "$out/bin/create_cap" \
>        --replace "/etc/create_ap.conf" "$out/etc/create_cap.conf"
> +    substituteInPlace ./src/scripts/create_ap \
> +      --replace "is_wifi_interface $\{WIFI_IFACE\}" "is_wifi_interface '$\{WIFI_IFACE'\}"

this outputs `substituteStream(): WARNING: pattern 'is_wifi_interface $\{WIFI_IFACE\}' doesn't match anything in file './src/scripts/create_ap'`

when dropped, the package still works
