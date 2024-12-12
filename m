From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Thu, 12 Dec 2024 08:41:28 +0000
Message-ID: <198728.rc1881610239@nixpkgs.nixlore.dev>
In-Reply-To: <198728.rc1879436910@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.rc1879436910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1881610239
X-GitHub-Login: K900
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

It's always hard to tell what is in scope of the bootloader script. IMO if there's an existing directory that contains anything but the files we're about to put there, we should just abort.
