From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 16:24:11 +0000
Message-ID: <222536.rc1225859566@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1225858832@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1225858832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1225859566
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
>      CONFIG_HS20=y
>      CONFIG_HT_OVERRIDES=y
>      CONFIG_IEEE80211AC=y
> +    CONFIG_IEEE80211AX=y

You are right, but there's a lot more unnecessary assignments already in there (e.g. CONFIG_IEEE80211AC=y is also default), mostly because the upstream `defconfig` changes from time to time. I don't see an issue with explicitly including stuff like this if just to document that it was being thought of.
