From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:47:09 +0000
Message-ID: <207039.rc1171949725@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171888198@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171888198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171949725
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -113,6 +117,23 @@ let
>        if test -n "$NIX_DISK_IMAGE" && ! test -e "$NIX_DISK_IMAGE"; then
>            ${qemu}/bin/qemu-img create -f qcow2 "$NIX_DISK_IMAGE" \
>              ${toString config.virtualisation.diskSize}M

Good point, I am doing this twice, also later. But we need to do a "copy on write" image backed by the system image to perform mutations as the system image is **read only**, a template, if you want.
