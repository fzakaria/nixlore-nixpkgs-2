From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 05:20:06 +0000
Message-ID: <95901.rc1976307151@nixpkgs.nixlore.dev>
In-Reply-To: <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976307151
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -611,6 +678,12 @@ sub addProfile {
>      addProfile $profile, "@distroName@ - Profile '$name'";
>  }
>  
> +# Atomically replace the BLS entries directory
> +my $entriesDir = "$bootPath/loader/entries";
> +rename $entriesDir, "$entriesDir.bak" or die "cannot rename $entriesDir to $entriesDir.bak: $!\n";
> +rename "$entriesDir.tmp", $entriesDir or die "cannot rename $entriesDir.tmp to $entriesDir: $!\n";
> +rmtree "$entriesDir.bak" or die "cannot remove $entriesDir.bak: $!\n";

This is similar to the `loader.conf` issue, but more severe. We do not necessarily own all the entries on the system. We can't just delete the whole `entries` directory. The `systemd-boot-builder.py` takes great care to only remove entries and files known to be owned by NixOS.
