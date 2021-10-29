From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Fri, 29 Oct 2021 02:41:29 +0000
Message-ID: <141942.c954363471@nixpkgs.nixlore.dev>
In-Reply-To: <141942@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#issuecomment-954363471
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd thanks, using `${stdenv.cc.targetPrefix}strip` works better:
```
$ du -hc $(readlink -e result)/**/*.ko*
5,0K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/avl/zavl.ko.xz
97K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/icp/icp.ko.xz
61K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/lua/zlua.ko.xz
21K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/nvpair/znvpair.ko.xz
37K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/spl/spl.ko.xz
33K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/unicode/zunicode.ko.xz
25K     /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zcommon/zcommon.ko.xz
809K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zfs/zfs.ko.xz
157K    /nix/store/56ah9x6xr7g9gy8j03b2xwfjxclr640x-zfs-kernel-2.1.1-5.14.14-armv7l-unknown-linux-gnueabihf/lib/modules/5.14.14/extra/zstd/zzstd.ko.xz
1,3M    total
```
I've submitted https://github.com/NixOS/nixpkgs/pull/143539 for merging that fix.
