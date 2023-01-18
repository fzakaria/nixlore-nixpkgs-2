From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Wed, 18 Jan 2023 12:36:39 +0000
Message-ID: <211295.rc1073479639@nixpkgs.nixlore.dev>
In-Reply-To: <211295.rc1073424469@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev> <211295.rc1073424469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#discussion_r1073479639
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -188,25 +188,26 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
> [...]
> +      # Create a bind mount for each of the mount points inside the target file
> +      # system. This preserves the validity of their absolute paths after changing
> +      # the root with `nixos-enter`.
> +      # Without this the bootloader installation may fail due to options that
> +      # contain paths referenced during evaluation, like initrd.secrets.
> +      # when not root, re-execute the script in an unshared namespace
> +      mount --rbind --mkdir / "$mountPoint";
> +      mount --make-rslave "$mountPoint";

`--rbind` mirrors the entire filesystem including submounts. If you do this with /mnt → /mnt/mnt you create a cycle that is impossible to unmount: /mnt/mnt is busy unless you unmount /mnt/mnt/mnt first and so on. `--make-rslave` makes /mnt/mnt a slave, which prevents the propagation of the unmount operations and allows to unmount just `/mnt/mnt`.
