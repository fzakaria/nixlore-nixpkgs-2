From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:04:20 +0000
Message-ID: <222536.rc1145065405@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144868466@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144868466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145065405
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -38,28 +56,59 @@ stdenv.mkDerivation rec {
> [...]
> +    CONFIG_SAE=y
> +    CONFIG_SAE_PK=y
> +
> +    CONFIG_OWE=y
> +    CONFIG_OCV=y
> +
> +    # TKIP is considered insecure and upstream support will be removed in the future
> +    CONFIG_NO_TKIP=y

I'm not sure if I am missing something but I think that's incorrect. This is an option to disable TKIP and it is commented out in the [defconfig for 2.10](https://w1.fi/cgit/hostap/tree/hostapd/defconfig?h=hostap_2_10#n397), so it's enabled unless there another mechanism at play that disables TKIP.
