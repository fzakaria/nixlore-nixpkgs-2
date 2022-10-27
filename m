From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RustDesk build panics at "could not find system library 'xi'"
Date: Thu, 27 Oct 2022 14:35:34 +0000
Message-ID: <197977.c1293622896@nixpkgs.nixlore.dev>
In-Reply-To: <197977@nixpkgs.nixlore.dev>
References: <197977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197977#issuecomment-1293622896
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is probably that the file at: `/nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev/lib/pkgconfig/xi.pc` should not be empty, probably there is some error in the filesystem. Try `sudo nix store repair /nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev` and on any other paths causing issues.

I would also check the system logs and the filesystem integrity to make sure the drive is not failing.


For reference, the contents of `/nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev/lib/pkgconfig/xi.pc` should be:
```
prefix=/nix/store/apyzyawxmq3r0zrsiisszs4s1lb3s3vr-libXi-1.8
exec_prefix=${prefix}
libdir=/nix/store/apyzyawxmq3r0zrsiisszs4s1lb3s3vr-libXi-1.8/lib
includedir=/nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev/include

Name: Xi
Description: X Input Extension Library
Version: 1.8
Requires: inputproto
Requires.private: x11 xext xfixes
Cflags: -I${includedir}
Libs: -L${libdir} -lXi
```
