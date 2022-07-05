From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 10:55:26 +0000
Message-ID: <180132.rc913663545@nixpkgs.nixlore.dev>
In-Reply-To: <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r913663545
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # missed: FAT12/16/32 MinixFS HFS+ OCFS
> +  buildInputs = [
> +    e2fsprogs
> +    ntfs3g
> +    xfsprogs
> +    reiserfsprogs
> +    reiser4progs
> +    jfsutils

These don't seem to be working yet.

```console
checking for uuid_unparse in -luuid... yes
checking for misc_test_bit in -lmisc... no
checking for reiserfs_open in -lcore... no
checking for reiser3_new_bread... no
checking for aal_device_open in -laal... no
configure: WARNING: Reiser4 support impossible without the aal and uuid libraries.
[...]
checking for ujfs_get_superblk in -lfs... no

[...]

 *      ReiserFSv3: no (library missing or unusable)
 *      Reiser4: no (library missing or unusable)
 [...]
 *      JFS: no (library missing or unusable)
 ```
