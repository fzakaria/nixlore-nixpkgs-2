From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Wed, 18 Jan 2023 12:14:58 +0000
Message-ID: <211295.rc1073458736@nixpkgs.nixlore.dev>
In-Reply-To: <211295.rc1073425521@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev> <211295.rc1073425521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#discussion_r1073458736
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -188,25 +188,26 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
> [...]
>  # configuration.
>  if [[ -z $noBootLoader ]]; then
>      echo "installing the boot loader..."
>      # Grub needs an mtab.
>      ln -sfn /proc/mounts "$mountPoint"/etc/mtab
> -    NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -- /run/current-system/bin/switch-to-configuration boot
> +    NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<EOF
> +      # Create a bind mount for each of the mount points inside the target file

`mount --rbind` is recursive. If you have mounted filesystems on /mnt/home and /mnt/boot, this will create /mnt/mnt/home and /mnt/mnt/boot as well.
