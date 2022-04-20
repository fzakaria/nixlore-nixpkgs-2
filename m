From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 12:45:03 +0000
Message-ID: <168510.rc854089956@nixpkgs.nixlore.dev>
In-Reply-To: <168510.rc853998442@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.rc853998442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r854089956
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
> @@ -44,6 +45,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace ./src/scripts/create_ap.service \
>        --replace "/usr/bin/create_ap" "$out/bin/create_cap" \
>        --replace "/etc/create_ap.conf" "$out/etc/create_cap.conf"

In case I would like to still package upstream systemd unit I'll have to correct the path to `create_ap` script and config file. This systemd unit should still work with the default upstream configuration. Using the module you'll be able to generate your own config.
