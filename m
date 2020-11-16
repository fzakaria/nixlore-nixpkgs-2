From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross GCC fails to build
Date: Mon, 16 Nov 2020 11:34:11 +0000
Message-ID: <103959.c727922951@nixpkgs.nixlore.dev>
In-Reply-To: <103959@nixpkgs.nixlore.dev>
References: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959#issuecomment-727922951
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is due to `loongson` related changes in `binutils`:


```
Changes in 2.33:

...

* For MIPS, Add -m[no-]fix-loongson3-llsc option to fix (or not) Loongson3
  LLSC Errata.  Add a --enable-mips-fix-loongson3-llsc=[yes|no] configure
  time option to set the default behavior. Set the default if the configure
  option is not used to "no".

...

Changes in 2.32:

...

* Add support for the MIPS Loongson EXTensions R2 (EXT2) instructions.

* Add support for the MIPS Loongson EXTensions (EXT) instructions.

* Add support for the MIPS Loongson Content Address Memory (CAM) ASE.

..

* Add support for the MIPS Loongson MultiMedia extensions Instructions (MMI)
  ASE.

```
(https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=blob_plain;f=gas/NEWS;;hb=refs/tags/binutils-2_35_1)

Looks like `stdenv` still contains `2.31.1`.
