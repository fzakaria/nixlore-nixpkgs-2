From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 05 Aug 2020 16:41:21 +0000
Message-ID: <93457.rc465860194@nixpkgs.nixlore.dev>
In-Reply-To: <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r465860194
X-GitHub-Login: 8573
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

Why have files containing only a single include directive each, rather than copying the files to be included (e.g., `….profile = builtins.readFile "${cfg.lxcPackage}/…"`)?  (I think in the latter case store optimisation should deduplicate the files, and, last I heard (which was years ago), it's easier on e.g. ZFS to have fewer tiny files.)
