From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 21 May 2023 16:17:46 +0000
Message-ID: <222536.rc1199792836@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1199778775@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1199778775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1199792836
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1190 @@
> [...]
> -        defaultText = literalExpression "config.system.nixos.distroId";
> -        example = "mySpecialSSID";
> -        type = types.str;
> -        description = lib.mdDoc "SSID to be used in IEEE 802.11 management frames.";
> -      };
> +          For each radio, hostapd requires a separate logical interface (like wlp3s0, wlp3s1, ...).
> +          A default interface is usually be created automatically by your system, but to use
> +          multiple radios with a single device, you will likely have to use {command}`iw` to create

Good call, that's probably a good thing to do.
