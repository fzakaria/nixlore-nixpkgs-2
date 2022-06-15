From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preloadLibraries: init
Date: Wed, 15 Jun 2022 20:49:29 +0000
Message-ID: <177788.c1156916454@nixpkgs.nixlore.dev>
In-Reply-To: <177788@nixpkgs.nixlore.dev>
References: <177788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177788#issuecomment-1156916454
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for cases when non-native ABI is ran? Like i686 binary of amd64 host or a qemu-emulated binary via binfmt-misc. I suspect at the very least you will get a warning about an attempt to load library from a wrong ABI.

libc.so.6 can't generally be used with an ld.so from different version as they share details of internal structure of glibc. I think this change will break all the glibc-using binaries that are not linked against currently active glibc (while previously they worked and loaded their version of `libc.so.6` that matches their `ld.so`).

Other distributions provide `/lib64/ld-linux-x86-64.so.2`/`/lib64/libc.so.6` for non-hermetic users and ensuring their versions only increase and are updated in lockstep.
