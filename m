From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Use the package specified in networking.firewall.package
Date: Tue, 06 Sep 2022 17:05:15 +0000
Message-ID: <181334.rc963971975@nixpkgs.nixlore.dev>
In-Reply-To: <181334.rc954973515@nixpkgs.nixlore.dev>
References: <181334@nixpkgs.nixlore.dev> <181334.rc954973515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181334#discussion_r963971975
X-GitHub-Login: lovesegfault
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

Thanks a bunch flokli, that makes a _lot_ more sense :)
