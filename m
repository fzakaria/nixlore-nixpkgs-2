From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Wed, 18 Jan 2023 01:30:44 +0000
Message-ID: <211295.rc1073000272@nixpkgs.nixlore.dev>
In-Reply-To: <211295.rc1072952335@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev> <211295.rc1072952335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#discussion_r1073000272
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -188,25 +188,26 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
> [...]
> +      # the root with `nixos-enter`.
> +      # Without this the bootloader installation may fail due to options that
> +      # contain paths referenced during evaluation, like initrd.secrets.
> +      # when not root, re-execute the script in an unshared namespace
> +      mount --rbind --mkdir / "$mountPoint";
> +      mount --make-rslave "$mountPoint";
> +      /run/current-system/bin/switch-to-configuration boot;
> +      umount -R "$mountPoint" && rmdir "$mountPoint"

The bind mount will disappear even without `umount`, but the directory has to be removed. 
I don't think it's necessary to use `trap` because `nixos-enter -c` does not `set -e`.
