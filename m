From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 12:19:44 +0000
Message-ID: <209128.rc1062413348@nixpkgs.nixlore.dev>
In-Reply-To: <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062413348
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,34 +43,34 @@ in stdenv.mkDerivation rec {
> [...]
>  
>      substituteInPlace lib/mount_util.c --replace "/bin/" "${util-linux}/bin/"
> -    '' + (if isFuse3 then ''
> -      # The configure phase will delete these files (temporary workaround for
> -      # ./fuse3-install_man.patch)
> -      install -D -m444 doc/fusermount3.1 $out/share/man/man1/fusermount3.1
> -      install -D -m444 doc/mount.fuse3.8 $out/share/man/man8/mount.fuse3.8
> -    '' else ''

Why it was removed I don't see replacement
