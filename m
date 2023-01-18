From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Wed, 18 Jan 2023 18:08:33 +0000
Message-ID: <209156.rc1073897584@nixpkgs.nixlore.dev>
In-Reply-To: <209156.patch.678eed323ffd@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev> <209156.patch.678eed323ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#discussion_r1073897584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -450,8 +450,9 @@ sub addEntry {
>  
>      # Include second initrd with secrets
>      if (-e -x "$path/append-initrd-secrets") {
> -        my $initrdName = basename($initrd);
> -        my $initrdSecretsPath = "$bootPath/kernels/$initrdName-secrets";
> +        # Name the initrd secrets after the system from which they're derived.
> +        my $systemName = basename(Cwd::abs_path("$path"));
> +        my $initrdSecretsPath = "$bootPath/kernels/$systemName-secrets";

This makes sense a lot of sense: it should have always been like this. 
I don't know why there's a `$initrdName` if the name is going to be `initrd` anyway... maybe it's not intentional.
