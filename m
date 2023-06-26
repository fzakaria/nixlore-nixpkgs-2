From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 26 Jun 2023 22:50:44 +0000
Message-ID: <222536.rc1242892186@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1242524468@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1242524468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1242892186
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1279 @@
> [...]
> +                  This is enabled by default, since the vase majority of devices
> +                  are expected to support this.
> +                '';
> +              };
> +
> +              capabilities = mkOption {
> +                type = types.listOf types.str;
> +                default = ["HT40" "HT40-" "SHORT-GI-20" "SHORT-GI-40"];

It's not implemented in hostapd, but in theory there's nothing preventing them from doing ACS on HT40- right? They seem to have a [TODO in there](https://w1.fi/cgit/hostap/tree/src/ap/acs.c#n1025). Do we still want to assert that anyway?
