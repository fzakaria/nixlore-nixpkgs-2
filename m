From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 05:18:24 +0000
Message-ID: <95901.rc1976306634@nixpkgs.nixlore.dev>
In-Reply-To: <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976306634
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -521,6 +530,58 @@ sub addEntry {
> [...]
> +
> +    # write entry to the temp directory
> +    writeFile("$bootPath/loader/entries.tmp/$name.conf", $entry);
> +
> +    # mark the default entry
> +    if (readlink($link) eq $defaultConfig) {
> +        writeFile("$bootPath/loader/loader.conf", "default $name.conf");
> +    }

FWIW, `loader.conf` is not actually part of BLS. That's specifically a systemd-boot thing.

But much more importantly, if another OS owns the `loader.conf` file on this machine, overwriting it is not acceptable. We cannot do that. We take NixOS's ownership of `loader.conf` as a given in `systemd-boot-builder.py`, but that is not a given with grub, because it doesn't use it. It is also a significant change in behavior for NixOS's existing grub support.
