From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Fri, 07 Aug 2020 06:51:52 +0000
Message-ID: <93457.rc466854832@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465860194@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465860194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466854832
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

Okay.  By _traceability_, do you mean the ability to tell that the profile is (or is equivalent to) a profile provided by upstream, or hasn't been (problematically) modified?  Why does copying versus include-ing make much of a difference?
