From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Thu, 27 Jan 2022 22:01:01 +0000
Message-ID: <156752.rc794033598@nixpkgs.nixlore.dev>
In-Reply-To: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r794033598
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,9 @@ sub addProfile {
> [...]
> -        my $version =
> -            -e "$link/nixos-version"
> -            ? readFile("$link/nixos-version")
> -            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
> -        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
> +        my $nixos_version = readFile("$link/nixos-version");
> +        my $kernel_version = basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
> +        addEntry("NixOS $nixos_version - generation " . nrFromGen($link) . ", kernel $kernel_version, built $date", $link);

```suggestion
        addEntry("NixOS $nixos_version - generation " . nrFromGen($link) . ", kernel $kernel_version, added $date", $link);
```

All we know about the build is that it happened in the past, probably. :alien:
