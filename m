From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 05 Aug 2020 16:59:21 +0000
Message-ID: <93457.rc465871419@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465860194@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465860194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r465871419
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -93,11 +93,15 @@ in
> [...]
> -      ];
>        packages = [ cfg.lxcPackage ];
> +      policies = {
> +        "bin/lxc-start".profile = ''
> +          #include ${cfg.lxcPackage}/etc/apparmor.d/usr.bin.lxc-start
> +        '';
> +        "lxc-containers".profile = ''
> +          #include ${cfg.lxcPackage}/etc/apparmor.d/lxc-containers

For the sake of traceability, and because not all filesystems dedup and not all machines have store optimisation turned on, I'm against that idea
