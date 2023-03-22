From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:10:02 +0000
Message-ID: <222536.rc1145076126@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144928434@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144928434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145076126
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1007 @@
> [...]
> +            message = ''hostapd interface ${interface} uses WPA2-SHA256 which requires defining a wpa password option'';
> +          }
> +        ])
> +        cfg.interfaces));
> +
> +    environment.systemPackages = [pkgs.hostapd];
> +
> +    services.udev.packages = optionals (any (i: i.countryCode != null) (attrValues cfg.interfaces)) [pkgs.crda];

Fully agreed, I just tried to not change the semantics of the original module. Will change.
