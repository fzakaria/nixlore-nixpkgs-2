From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Fri, 07 Aug 2020 14:51:58 +0000
Message-ID: <93457.rc467090767@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465860194@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465860194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467090767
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

I mean it makes it easy to answer the question "what package did this text come from" without having to dig through nixpkgs code. Otherwise, for saving on what amounts to a handful of small files, it seems like a weird overcomplication of things, especially since as I mentioned, dedup isn't remotely guaranteed, and without it this would be detrimental
