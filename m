From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Thu, 12 Dec 2024 00:24:56 +0000
Message-ID: <198728.rc1881194503@nixpkgs.nixlore.dev>
In-Reply-To: <198728.rc1879436910@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.rc1879436910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1881194503
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
> @@ -77,12 +78,13 @@ addEntry() {
> [...]
> -      # ln -sfT: overrides target even if it exists.
> -      ln -sfT $(readlink -f $path) /boot/default/system
> -      ln -sfT $(readlink -f $path/init) /boot/default/init
> -      ln -sfT $extraLnArgs $initrd /boot/default/initrd
> -      ln -sfT $extraLnArgs $kernel /boot/default/kernel
> +      # Clean up the /boot/default directory created by earlier
> +      # versions of generations-dir.
> +      if test -d $defaultdir -a ! -L $defaultdir; then

The delete is required. If `$defaultdir` is not deleted, then the following `ln` would error out with `ln: default: cannot overwrite directory`.

Further up, there is an unconditional `rm -Rf /boot/system*`. The updates are already destructive and not atomic. Improvements in those areas would be nice, but is it a blocker?

Is the concern that users are storing files in `/boot/default` other than those created by `generationsDir`? If so, then what kind of warning would help? At this point in the script, we either finish setting up `/boot` or the user is left with an unbootable system.
