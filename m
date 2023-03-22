From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 14:03:14 +0000
Message-ID: <222536.rc1144867096@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1144867096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -38,28 +56,59 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # TKIP is considered insecure and upstream support will be removed in the future
> +    CONFIG_NO_TKIP=y
> +
> +    # Enable Wi-Fi Protected Setup
> +    CONFIG_WPS=y
> +    CONFIG_WPS_UPNP=y
> +    CONFIG_WPS_NFC=y

I'm opposed to reenabling WPS, as it is considered insecure and upstream does not enable it either.
