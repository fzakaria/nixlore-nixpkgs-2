From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Wed, 26 Jan 2022 12:00:59 +0000
Message-ID: <156752.rc792566649@nixpkgs.nixlore.dev>
In-Reply-To: <156752.rc792518368@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.rc792518368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r792566649
X-GitHub-Login: dasJ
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

I like that fallback idea. It gives users like me who set their `LOCALVERSION` that string in the grub menu and also gives people who build without modules a way to boot
