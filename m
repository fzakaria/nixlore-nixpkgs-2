From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 11:52:39 +0000
Message-ID: <180132.rc913708708@nixpkgs.nixlore.dev>
In-Reply-To: <180132.rc913663545@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.rc913663545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r913708708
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

https://wipefreespace.sourceforge.io/docs/Filesystems-support.html

Reiser3 needs modifications to what `reiserfsprogs` installs and might complicate configuration abit, maybe not worth it.
> Support: using the library from `reiserfsprogs`, but that library is not a part of any official development package.
> [...]
> - the development package for reiserfsprogs (header files - *.h - and compiled static libraries - *.a - from the package). 
> 
> [...]
> **WARNING**: If both ReiserFSv3 and ReiserFSv4 are enabled, the program may refuse to link
> **WARNING**: If both ReiserFSv3 and MinixFS are enabled, the program may refuse to link
> **WARNING**: If both ReiserFSv3 and JFS are enabled, you **MUST** either disable the support for either of these filesystems (you can compile two versions of the program) or fix the ReiserFSv3 library yourself

Reiser4 is just missing `libaal`.
> - development package for `reiser4progs`, `libuuid` (`e2fsprogs` or `e2fsprogs-libs`) and `libaal`

JFS also needs modifications to what `jfsutils` installs.
> Compile `jfsutils`, then copy all the `jfs_*.h` header files from the `include` subdirectory and the `libfs.a` file to a directory where the C compiler can find them
