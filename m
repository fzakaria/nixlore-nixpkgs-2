From: "jjthiessen" <jjthiessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4B: u-boot gives up at first >2TB usb drive
Date: Sun, 04 Jul 2021 05:16:17 +0000
Message-ID: <127814.c873523810@nixpkgs.nixlore.dev>
In-Reply-To: <127814@nixpkgs.nixlore.dev>
References: <127814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127814#issuecomment-873523810
X-GitHub-Login: jjthiessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar problem. In my case, I only have a 5TB drive --- so it's not the same setup, but the reported errors are verbatim --- U-Boot is reporting the same incorrect GPT header signature (`0x5F6F727473696420`) for me.

```
GPT: first_usable_lba incorrect: 22 > 0
find_valid_gpt: *** ERROR: Invalid GPT ***
GUID Partition Table Header signature is wrong: 0x5F6F727473696420 != 0x5452415020494645
find_valid_gpt: *** ERROR: Invalid Backup GPT ***
```

My problematic drive is an external Seagate. The actual GPT header signature looks fine to me based on a hexdump of the first 4KiB (I can't see where it's getting the reported signature from).

```
$ sudo hexdump -Cn 4096 /dev/sdb
00000000  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
000001c0  02 00 ee ff ff ff 01 00  00 00 ff ff ff ff 00 00  |................|
000001d0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
000001f0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 55 aa  |..............U.|
00000200  45 46 49 20 50 41 52 54  00 00 01 00 5c 00 00 00  |EFI PART....\...|
00000210  a9 31 e9 57 00 00 00 00  01 00 00 00 00 00 00 00  |.1.W............|
00000220  ae d9 30 46 02 00 00 00  22 00 00 00 00 00 00 00  |..0F....".......|
00000230  8d d9 30 46 02 00 00 00  0e 90 bd 0b db 65 57 48  |..0F.........eWH|
00000240  83 63 da cb 85 85 4e 24  02 00 00 00 00 00 00 00  |.c....N$........|
00000250  80 00 00 00 80 00 00 00  54 d7 0b 3e 00 00 00 00  |........T..>....|
00000260  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00000400  28 73 2a c1 1f f8 d2 11  ba 4b 00 a0 c9 3e c9 3b  |(s*......K...>.;|
00000410  9c f8 bd 41 4d 81 fb 42  9a 81 03 5b df b9 ee b5  |...AM..B...[....|
00000420  00 08 00 00 00 00 00 00  ff ff 0f 00 00 00 00 00  |................|
00000430  00 00 00 00 00 00 00 00  45 00 53 00 50 00 00 00  |........E.S.P...|
00000440  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00000480  6d fd 57 06 ab a4 c4 43  84 e5 09 33 c8 4b 4f 4f  |m.W....C...3.KOO|
00000490  e3 5a 71 a1 d2 68 12 41  86 89 b0 f6 f9 d2 e6 66  |.Zq..h.A.......f|
000004a0  00 00 10 00 00 00 00 00  ff ff ff 00 00 00 00 00  |................|
000004b0  00 00 00 00 00 00 00 00  70 00 72 00 69 00 6d 00  |........p.r.i.m.|
000004c0  61 00 72 00 79 00 00 00  00 00 00 00 00 00 00 00  |a.r.y...........|
000004d0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00000500  af 3d c6 0f 83 84 72 47  8e 79 3d 69 d8 47 7d e4  |.=....rG.y=i.G}.|
00000510  b9 87 64 bc c8 ab f7 4b  81 55 33 f9 d4 ba 8a 24  |..d....K.U3....$|
00000520  00 00 00 01 00 00 00 00  ff ff ff 0f 00 00 00 00  |................|
00000530  00 00 00 00 00 00 00 00  70 00 72 00 69 00 6d 00  |........p.r.i.m.|
00000540  61 00 72 00 79 00 00 00  00 00 00 00 00 00 00 00  |a.r.y...........|
00000550  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00000580  af 3d c6 0f 83 84 72 47  8e 79 3d 69 d8 47 7d e4  |.=....rG.y=i.G}.|
00000590  f6 bd b4 7a 9f 84 87 44  ad c1 5b 1a bb f3 b6 67  |...z...D..[....g|
000005a0  00 00 00 10 00 00 00 00  ff d7 30 46 02 00 00 00  |..........0F....|
000005b0  00 00 00 00 00 00 00 00  70 00 72 00 69 00 6d 00  |........p.r.i.m.|
000005c0  61 00 72 00 79 00 00 00  00 00 00 00 00 00 00 00  |a.r.y...........|
000005d0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00001000
```
