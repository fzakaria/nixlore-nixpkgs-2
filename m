From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Sun, 27 Jun 2021 18:10:16 +0000
Message-ID: <128262.c869204135@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#issuecomment-869204135
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a little further in debugging the segfault by running in `gdb` with
```
cd $(dirname "$(readlink -f "$(command -v "AWS VPN Client")")")/.. && nix run nixpkgs.gdb -c gdb awsvpnclient/".AWS VPN Client-wrapped"
(gdb) run
```
which results in
```
Thread 1 ".AWS VPN Client" received signal SIGSEGV, Segmentation fault.
0x00007fff4d6742d6 in findElementWithHash (pH=0x8e4fe0, pKey=0x7fff4d7ae95f "charindex", pHash=0x0)
    at ../core/sqlite3.c:32947
32947	../core/sqlite3.c: No such file or directory.
```

```
(gdb) bt
#0  0x00007fff4d6742d6 in findElementWithHash (pH=0x857820, pKey=0x7fff4d7ae95f "charindex", pHash=0x0) at ../core/sqlite3.c:32947
#1  0x00007fff4d67446a in sqlite3HashFind (pH=0x857820, pKey=0x7fff4d7ae95f "charindex") at ../core/sqlite3.c:33006
#2  0x00007fff4d6dc4cc in sqlite3FindFunction (db=0x8575e8, zName=0x7fff4d7ae95f "charindex", nArg=2, enc=1 '\001', createFlag=0 '\000') at ../core/sqlite3.c:115551
#3  0x00007fff4d768969 in RegisterExtensionFunctions (db=0x8575e8) at ../contrib/extension-functions.c:1817
#4  0x00007fff4d769024 in sqlite3_open_interop (filename=0x7fff58223648 "/home/matt/.config/AWSVPNClient/awsvpnclientmetrics.db", vfsName=0x0, flags=6, extFuncs=1,
    ppdb=0x7fffffffa4b8) at interop.c:429
#5  0x00007fff80617316 in ?? ()
#6  0x007f007f007f007f in ?? ()
#7  0x00000000010a0021 in ?? ()
#8  0x00007ffff7583718 in vtable for InlinedCallFrame () from /nix/store/jxvwn64g5n8ipggwhw5yqn5s311dn95m-aws-client-vpn-1.0.0/awsvpnclient/libcoreclr.so
#9  0x00007fffffffb798 in ?? ()
#10 0x00007fff8069d108 in ?? ()
#11 0x00007fff8069d108 in ?? ()
#12 0x00007fffffffa390 in ?? ()
#13 0x00007fff80617316 in ?? ()
#14 0x00007fffffffa430 in ?? ()
#15 0x00007fff58223638 in ?? ()
#16 0x00007fff8069d108 in ?? ()
#17 0x0000000000635f20 in ?? ()
#18 0x00007fffffffa4b8 in ?? ()
#19 0x0000000000000000 in ?? ()
```

So it looks like the segfault is happening inside sqlite (but I'm thinking this is more likely to be a manifestation of the problem than a root cause?)
