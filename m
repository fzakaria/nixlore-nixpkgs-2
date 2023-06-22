From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 09:43:24 +0000
Message-ID: <222536.rc1238277558@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1238083149@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1238083149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238277558
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
> +        )
> +        cfg.radios));
> 
> -    environment.systemPackages =  [ pkgs.hostapd ];
> +    environment.systemPackages = [cfg.package];
> 
> -    services.udev.packages = optionals (cfg.countryCode != null) [ pkgs.crda ];
> +    services.udev.packages = with pkgs; [crda];

Same thing here.
