From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 23 Dec 2022 00:44:30 +0000
Message-ID: <156752.rc1055956304@nixpkgs.nixlore.dev>
In-Reply-To: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r1055956304
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,18 @@ sub addProfile {
> [...]
> +        my $kernel_version = "unknown";
> +        if (scalar @module_dirs > 0) {
> +            $kernel_version = basename($module_dirs[0]);
> +        } elsif ($kernel_dir =~ /.*-linux-(.*$)/msx) {
> +            $kernel_version = $1;
> +        }
> +
> +        addEntry("NixOS $nixos_version - generation " . nrFromGen($link) . ", kernel $kernel_version, added $date", $link);

Hum, would it be possible to allow for a custom format string here? This would solve all the issues previously described + add some flexibility to the setup.
