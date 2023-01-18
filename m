From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Wed, 18 Jan 2023 11:37:04 +0000
Message-ID: <211295.rc1073424112@nixpkgs.nixlore.dev>
In-Reply-To: <211295.patch.2bc5625877e3@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev> <211295.patch.2bc5625877e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#discussion_r1073424112
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -188,25 +188,26 @@ nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
> [...]
> +    NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<EOF
> +      # Create a bind mount for each of the mount points inside the target file
> +      # system. This preserves the validity of their absolute paths after changing
> +      # the root with `nixos-enter`.
> +      # Without this the bootloader installation may fail due to options that
> +      # contain paths referenced during evaluation, like initrd.secrets.
> +      # when not root, re-execute the script in an unshared namespace
> +      mount --rbind --mkdir / "$mountPoint";

```suggestion
      mount --rbind --mkdir / ${mountPoint@Q}
```

or export `mountPoint` and use single quotes or a quoted EOF.

No need for semicolons.
