From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: extract GRUB EFI boot logic and offer systemd-boot as an alternative
Date: Tue, 01 Aug 2023 21:20:17 +0000
Message-ID: <246441.rc1281167235@nixpkgs.nixlore.dev>
In-Reply-To: <246441.patch.e395a6d3350c@nixpkgs.nixlore.dev>
References: <246441@nixpkgs.nixlore.dev> <246441.patch.e395a6d3350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246441#discussion_r1281167235
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/systemd-boot-efi-image.nix b/nixos/modules/installer/cd-dvd/systemd-boot-efi-image.nix
> @@ -0,0 +1,153 @@
> [...]
> +      image_size=$(( ($usage_size * 110) / 100 ))
> +      # Make the image fit blocks of 1M
> +      block_size=$((1024*1024))
> +      image_size=$(( ($image_size / $block_size + 1) * $block_size ))
> +      echo "Usage size: $usage_size"
> +      echo "Image size: $image_size"
> +      truncate --size=$image_size "$out"
> +      mkfs.vfat --invariant -i 12345678 -n EFIBOOT "$out"

As you mention, it would be nice to factor this into a reusable function. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix does something very similar. It could also be used here.
