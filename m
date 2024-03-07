From: "qkaiser" <qkaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Thu, 07 Mar 2024 09:24:50 +0000
Message-ID: <219169.c1983080946@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-1983080946
X-GitHub-Login: qkaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does the bigendian variant do? Do we need both?

sasquatch is built on top of squashfs-tools to support non standard squashfs filesystems. By the standard, squashfs version 4.0 filesystems are fixed little-endian. There are no big-endian 4.0 filesystems. However, embedded vendors love to mess with standards. So instead of adapting squashfs-tools code, we build a version with `__BYTE_ORDER` swapped which is the `sasquatch-v4be` binary. This binary can handle non-standard squashfs v4 big-endian filesystems.

More information about the big-endian variant can be found at https://github.com/onekey-sec/sasquatch/commit/0c65f00de7c7cc3382302256fddd06ba10ed7b01

Here's a small preview of what vendors do with squashfs. Cells with a star (*) are standard.


type | v2​ | v3​ | v4 | DDWRT v3​ | Broadcom v3​ | ??? v3​ | AVM​ | Netgear​ 
-------|-----|-----|-----|-----------------|---------------------|----------|--------|------------|
magic (LE) | hsqs*​ | hsqs*​ | hsqs*​ | hsqt​ | shsq​  | zlqs​ | Header in BE, but chunks in LE.​ | Let‘s use a non standard LZMA + XZ compression !​ |
magic (BE)​ | sqsh*​ | sqsh*​ | sqsh​ | tqsh​ | qshs​ | sqlz​ | / | / |
