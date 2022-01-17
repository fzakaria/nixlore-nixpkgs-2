From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: 2.9 -> 2.10; wpa_supplicant: 2.9 -> 2.10
Date: Mon, 17 Jan 2022 13:20:45 +0000
Message-ID: <155266.rc785999747@nixpkgs.nixlore.dev>
In-Reply-To: <155266.patch.90482284fa12@nixpkgs.nixlore.dev>
References: <155266@nixpkgs.nixlore.dev> <155266.patch.90482284fa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155266#discussion_r785999747
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -16,38 +16,8 @@ stdenv.mkDerivation rec {
> [...]
> -      sha256 = "12npqp2skgrj934wwkqicgqksma0fxz09di29n1b5fm5i4njl8d8";
> -    })
> -    # In wpa_supplicant and hostapd 2.9, forging attacks may occur because AlgorithmIdentifier parameters are mishandled in tls/pkcs1.c and tls/x509v3.c.
> -    (fetchpatch {
> -      name = "CVE-2021-30004.patch";
> -      url = "https://w1.fi/cgit/hostap/patch/?id=a0541334a6394f8237a4393b7372693cd7e96f15";
> -      sha256 = "1gbhlz41x1ar1hppnb76pqxj6vimiypy7c4kq6h658637s4am3xg";
> +      url = "https://raw.githubusercontent.com/openwrt/openwrt/eefed841b05c3cd4c65a78b50ce0934d879e6acf/package/network/services/hostapd/patches/300-noscan.patch";

Is there a particular reason for this URL change? The pointed content seems identical.
