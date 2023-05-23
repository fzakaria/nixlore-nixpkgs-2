From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Tue, 23 May 2023 23:59:39 +0000
Message-ID: <233707.rc1203179007@nixpkgs.nixlore.dev>
In-Reply-To: <233707@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1203179007
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1098,20 +1098,23 @@ in
>            noCheck = true; # fsck fails on a r/o filesystem
>          };
>        }
> +      (lib.mkIf (config.boot.initrd.systemd.enable && cfg.writableStore) {

FYI, in the diskless VM PR, I will introduce this definitely and remove any manual mount.
