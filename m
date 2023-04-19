From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 21:51:00 +0000
Message-ID: <207039.rc1171888198@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171888198
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -113,6 +117,23 @@ let
>        if test -n "$NIX_DISK_IMAGE" && ! test -e "$NIX_DISK_IMAGE"; then
>            ${qemu}/bin/qemu-img create -f qcow2 "$NIX_DISK_IMAGE" \
>              ${toString config.virtualisation.diskSize}M

These lines are not needed anymore, are they? You are creating the disk image differently below or am I missing something?
