From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Sat, 28 May 2022 00:03:26 +0000
Message-ID: <174736.rc884036007@nixpkgs.nixlore.dev>
In-Reply-To: <174736.rc883805703@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.rc883805703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r884036007
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -1,30 +1,33 @@
> [...]
> -    substituteInPlace src/Makefile.in --replace /sbin '@sbindir@'
> -    substituteInPlace ntfsprogs/Makefile.in --replace /sbin '@sbindir@'
> -    substituteInPlace libfuse-lite/mount_util.c \
> -      --replace /bin/mount ${mount}/bin/mount \
> -      --replace /bin/umount ${mount}/bin/umount
> -  '';
> +  patches = [
> +    # https://github.com/tuxera/ntfs-3g/pull/39

Currently since they're not merged upstream yet (discussion ongoing...) the only origin for a fetchpatch would be my personal fork, which I think would be overall worse than just carrying these small patches here (my development fork of ntfs-3g isn't meant to be a long term immutable location).
