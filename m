From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 17:35:39 +0000
Message-ID: <93560.c688450220@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688450220
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm understanding correctly, the issue is that `/tmp` is still being used in many places despite `$TMP` being set to a non-`/tmp` path. As another example from the hydra list

https://hydra.nixos.org/build/126586507/nixlog/1

```
Compiling ncftpget:                                                   [ERROR]  
  gcc -D_REENTRANT -O2 -W -Wall -Wno-format-y2k -fstack-protector-all -D_FORTIF
  Y_SOURCE=2 -DLINUX=59116 -DLINUX_GLIBC=23100 -Dsh_util -DO_S="linux-x86_64-gl
  ibc2.31" -DSYSCONFDIR="/nix/store/aaakh5iza6n1b0p246gi6w5mkx6y561b-ncftp-3.2.
  6/etc" -DHAVE_CONFIG_H -DLINUX=59116 -DLINUX_GLIBC=23100 -I/build/ncftp-3.2.6
   -I../libncftp -I../Strn -I../sio -I/build/ncftp-3.2.6 -I/build/ncftp-3.2.6/l
  ibncftp -I/build/ncftp-3.2.6/sio -I/build/ncftp-3.2.6/Strn gpshare.o bookmark
  .o preffw.o spoolutil.o util.o gl_getline.o version.o ncftpget.c -o ../bin/nc
  ftpget -L../libncftp -L../Strn -L../sio -L/build/ncftp-3.2.6/libncftp -L/buil
  d/ncftp-3.2.6/sio -L/build/ncftp-3.2.6/Strn -lncftp -lStrn -lsio -lresolv
  impure path `/tmp/ccAJpfhO.o' used in link
```

Perhaps a better patch then would have not been to replace `/tmp` with `$TMP`, but rather to accept both both `/tmp` and `$TMP` (and presumable `$TEMP` and `$TMPDIR` too, just to cover them all)? This would be easy to do.
