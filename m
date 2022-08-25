From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Use the package specified in networking.firewall.package
Date: Thu, 25 Aug 2022 13:32:13 +0000
Message-ID: <181334.rc954973515@nixpkgs.nixlore.dev>
In-Reply-To: <181334.patch.7689468a4ba2@nixpkgs.nixlore.dev>
References: <181334@nixpkgs.nixlore.dev> <181334.patch.7689468a4ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181334#discussion_r954973515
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

I'm confused, you add the firewall package only when the firewall is disabled?
