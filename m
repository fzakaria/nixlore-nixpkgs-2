From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sat, 08 Aug 2020 00:56:38 +0000
Message-ID: <93457.rc467340817@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465860194@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465860194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467340817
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

I no longer meant to promote copying the file, but I remained confused, but I think I've answered my question by finding that, given a `/etc/apparmor.d/bin/lxc-start` that looks like—
```
include /nix/store/n8cvxn9sy84pz3s4vmdva8hylwkd92lg-lxc-4.0.3/etc/apparmor.d/usr.bin.lxc-start
```
—there is the command `nix-store -qb pname /nix/store/n8cvxn9sy84pz3s4vmdva8hylwkd92lg-lxc-4.0.3` that will say that the profile came from a derivation with `pname = "lxc"`, by which one then could determine that, _if_ it came from nixpkgs, then it came from `pkgs.lxc`, which possibility one then could check by building `pkgs.lxc` and seeing that it has the same store path hash.

At the time of my initial comment, I'm afraid I was, for which I apologize, unaware of any way to determine that the profile came from `pkgs.lxc` besides making the educated (and likely harder-to-automate) guess that it did and checking the store path hash of `pkgs.lxc`, in which case it wouldn't be much more difficult to check that a copied file equals some file from `pkgs.lxc`.
