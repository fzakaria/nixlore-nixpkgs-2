From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 16:34:37 +0000
Message-ID: <222536.rc1225862440@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1225859518@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1225859518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1225862440
X-GitHub-Login: dblsaiko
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

> CONFIG_IPV6=y
> CONFIG_RSN_PREAUTH=y

These aren't in 2.10: https://w1.fi/cgit/hostap/tree/wpa_supplicant/defconfig?h=hostap_2_10
