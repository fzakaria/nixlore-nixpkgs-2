From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Tue, 28 Nov 2023 17:22:28 +0000
Message-ID: <233707.rc1408125372@nixpkgs.nixlore.dev>
In-Reply-To: <233707.rc1203179007@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.rc1203179007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1408125372
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1098,20 +1098,23 @@ in
>            noCheck = true; # fsck fails on a r/o filesystem
>          };
>        }
> +      (lib.mkIf (config.boot.initrd.systemd.enable && cfg.writableStore) {

~~What is the diskless VM PR?~~ It got referenced below.
