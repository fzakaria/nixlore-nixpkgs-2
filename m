From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Use the package specified in networking.firewall.package
Date: Thu, 25 Aug 2022 16:14:53 +0000
Message-ID: <181334.rc955175710@nixpkgs.nixlore.dev>
In-Reply-To: <181334.rc954973515@nixpkgs.nixlore.dev>
References: <181334@nixpkgs.nixlore.dev> <181334.rc954973515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181334#discussion_r955175710
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -319,7 +319,7 @@ in
>          }
>        ];
>  
> -      environment.systemPackages = [ pkgs.iptables ];
> +      environment.systemPackages = optional (!config.networking.firewall.enable) config.networking.firewall.package;

It's added already by the firewall module if `networking.firewall.enable` is true. Should I always add it regardless?
