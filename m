From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 16:31:58 +0000
Message-ID: <222536.rc1225862058@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1225859518@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1225859518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1225862058
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -38,28 +56,54 @@ stdenv.mkDerivation rec {
> [...]
> +    CONFIG_OWE=y
> +    CONFIG_OCV=y
> +
> +    # TKIP is considered insecure and upstream support will be removed in the future
> +    CONFIG_NO_TKIP=y
> +
> +    # Misc
> +    CONFIG_PKCS12=y

There seems to be a more fundamental question on how we want to handle this. Do we only want to track differences from upstream defconfig, or do we want to explicitly list all options that were considered?

CONFIG_OWE is necessary for WPA3 compatibility, so we shouldn't disable that. Disabling CONFIG_WNM by default seems like a good idea since its implementation is incomplete.
