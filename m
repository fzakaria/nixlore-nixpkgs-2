From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Thu, 05 Jan 2023 13:56:28 +0000
Message-ID: <209156.rc1062499887@nixpkgs.nixlore.dev>
In-Reply-To: <209156.rc1062484948@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev> <209156.rc1062484948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#discussion_r1062499887
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -450,7 +450,8 @@ sub addEntry {
>  
>      # Include second initrd with secrets
>      if (-e -x "$path/append-initrd-secrets") {
> -        my $initrdName = basename($initrd);
> +        # Name the initrd secrets after the system from which they're derived.
> +        my $initrdName = basename(Cwd::abs_path("$path"));

Good point, I'm updating this.
