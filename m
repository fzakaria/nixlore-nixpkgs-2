From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation
Date: Mon, 03 Apr 2023 15:12:38 +0000
Message-ID: <224282.rc1156102049@nixpkgs.nixlore.dev>
In-Reply-To: <224282.patch.100b3bdcaf5a@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev> <224282.patch.100b3bdcaf5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282#discussion_r1156102049
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -207,11 +207,17 @@ with lib;
>          });
>        in
>        ''
> -        ${vma}/bin/vma create "vzdump-qemu-${cfg.filenameSuffix}.vma" \
> +        echo diskImage = $diskImage

can you remove the debugging stuff?
