From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Wed, 18 Jan 2023 13:42:33 +0000
Message-ID: <211295.rc1073551096@nixpkgs.nixlore.dev>
In-Reply-To: <211295.rc1073424112@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev> <211295.rc1073424112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#discussion_r1073551096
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

We are currently [injecting](https://en.wikipedia.org/wiki/Code_injection) `$mountPoint` into the script because of the unquoted EOF, so if that value happened to contain a character that Bash treats specially inside double quotes (e.g. `"`, `\` or `$`) things would break. `${mountPoint@Q}` expands to a quoted Bash string representing `$mountPoint` which is safe to inject.

While this is extremely unlikely to matter here (at worst you might get more confusing errors than necessary if you mess up the argument to `--mount-point`), avoiding injections is good practice, and I think using `"$mountPoint"` gives a false sense that this is just a normal shell variable expansion (it is, but in the wrong shell!).

I think using `@Q` is fine since the shebang is `runtimeShell` (we don't have to worry about weird macos-compatible versions of bash, or the outdated bash from bootstrap-tools). In fact it's already used [in this file](https://github.com/NixOS/nixpkgs/blob/76645347bd7dadd7164de2e57084373e3dfe6304/nixos/modules/installer/tools/nixos-install.sh#L223).
