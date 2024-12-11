From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Wed, 11 Dec 2024 06:47:13 +0000
Message-ID: <198728.rc1879436910@nixpkgs.nixlore.dev>
In-Reply-To: <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1879436910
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

This feels very dangerous. Maybe at least log a warning?
