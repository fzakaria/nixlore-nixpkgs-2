From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Tue, 07 Jun 2022 15:57:21 +0000
Message-ID: <174736.rc891413402@nixpkgs.nixlore.dev>
In-Reply-To: <174736.rc883805703@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.rc883805703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r891413402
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

FWIW I strongly disagree -- these commits aren't part of the ntfs-3g repository (not merged) and relying on these URLs would be relying on what is arguably a GitHub bug / implementation detail (on top of masking the unofficial nature of the patches). The best alternative to vendoring would be fetching from my own GH fork (the authoritative source for these patches, right now) and I don't feel like having my random personal development fork be a stable source of truth for anything.
