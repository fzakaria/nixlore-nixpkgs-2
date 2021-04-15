From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: fix mount.fuse -o setuid=...
Date: Thu, 15 Apr 2021 20:00:54 +0000
Message-ID: <119562.rc614355334@nixpkgs.nixlore.dev>
In-Reply-To: <119562.patch.fbb8dbdac682@nixpkgs.nixlore.dev>
References: <119562@nixpkgs.nixlore.dev> <119562.patch.fbb8dbdac682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119562#discussion_r614355334
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -54,13 +54,14 @@ in stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace lib/mount_util.c --replace /bin/ ${util-linux}/bin/
>      '' + (if isFuse3 then ''
>        # The configure phase will delete these files (temporary workaround for
>        # ./fuse3-install_man.patch)
>        install -D -m444 doc/fusermount3.1 $out/share/man/man1/fusermount3.1
>        install -D -m444 doc/mount.fuse3.8 $out/share/man/man8/mount.fuse3.8
>      '' else ''
> +      substituteInPlace util/mount.fuse.c --replace '"su"' '"${shadow.su}/bin/su"'

Not sure if this is really a good idea. Do you know why `/run/wrappers/bin` isn't in your `$PATH`? Given that `mount.fuse` should only be relevant for `root` this should be fine but usually we'd want the setuid `su` here.

In any case I feel like the commit message should explain the reasoning for this.
