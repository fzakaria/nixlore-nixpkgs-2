From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Wed, 26 Jan 2022 11:03:38 +0000
Message-ID: <156752.rc792526668@nixpkgs.nixlore.dev>
In-Reply-To: <156752.rc792518368@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.rc792518368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r792526668
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,9 @@ sub addProfile {
> [...]
>          my $date = strftime("%F", localtime(lstat($link)->mtime));
> -        my $version =
> -            -e "$link/nixos-version"
> -            ? readFile("$link/nixos-version")
> -            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
> -        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
> +        my $nixos_version = readFile("$link/nixos-version");
> +        my $kernel_version = basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);

Well it does feel a little bit more fragile, in that it restricts the kernel naming convention.
On the other hand using `lib/modules` currently prevents people that compile their kernel without modules from using the nixos boot loader machinery (because that directory will then not exist).
