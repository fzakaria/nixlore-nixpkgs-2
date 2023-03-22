From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 14:04:09 +0000
Message-ID: <222536.rc1144868466@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1144868466
X-GitHub-Login: mweinelt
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

Already not enable in `defconfig` on 2.10.
