From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Mon, 30 May 2022 21:39:12 +0000
Message-ID: <174736.rc885086489@nixpkgs.nixlore.dev>
In-Reply-To: <174736.rc883805703@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.rc883805703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r885086489
X-GitHub-Login: SuperSandro2000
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

Fetching https://github.com/tuxera/ntfs-3g/commit/31d73a11ee7f404c2195a357a9bc97fa2eb48061.patch and https://github.com/tuxera/ntfs-3g/commit/b44a5070d4d6374e61d7ca27c48b620d98b2aa8d.patch is fine.
Vendoring should be avoided to keep the repo size managable.
