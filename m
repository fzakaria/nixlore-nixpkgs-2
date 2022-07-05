From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 23:35:27 +0000
Message-ID: <180132.rc914284009@nixpkgs.nixlore.dev>
In-Reply-To: <180132.rc913663545@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.rc913663545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r914284009
X-GitHub-Login: catap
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

@OPNA2608 thanks; I've fixed reiser4 and JFS; removed attempt to use reiser3.

Right now it is configured like:
```
 *      Ext2/3/4: yes
 *      NTFS: yes
 *      XFS: yes
 *      ReiserFSv3: no (library missing or unusable)
 *      Reiser4: yes
 *      FAT12/16/32: no (library missing or unusable)
 *      MinixFS: no (library missing or unusable)
 *      JFS: yes
 *      HFS+: no (library missing or unusable)
 *      OCFS: no (library missing or unusable)
```
