From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Thu, 29 Dec 2022 04:28:39 +0000
Message-ID: <205859.c1367065696@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1367065696
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some more time to dig into this.  sssd uses system libtalloc, which is on 2.3.3, but samba has moved to 2.3.4 and talloc_magic is derived from the version, but it seems thats not the only issue.  If I upgrade libtalloc to 2.3.4 I see a matching talloc_magic in libtalloc.so.2 and libtalloc-samba4.so:
```
(No debugging symbols found in /nix/store/l244cf63xajbhbc31sa6gzrwmgpil9n4-talloc-2.3.4/lib/libtalloc.so.2)
(gdb) p/x (int)talloc_magic
$1 = 0xea17f070
```
```
Reading symbols from /nix/store/vn56viwfqi8d443s2mhcynp1s1q4bpg3-samba-4.17.4/lib/samba/libtalloc-samba4.so...
(gdb) p/x (int)talloc_magic
$1 = 0xea17f070
```
But in the coredump from sssd_be:
```
(gdb) p/x talloc_magic
$13 = 0x5d0b1b00
(gdb) p &talloc_magic   
$14 = (unsigned int *) 0x7fbd1b961008 <talloc_magic> 
```
but that address is in the libtalloc-samba4.so address space:
```
0x7fbd1b961000     0x7fbd1b962000     0x1000     0xa000 /nix/store/vn56viwfqi8d443s2mhcynp1s1q4bpg3-samba-4.17.4/lib/samba/libtalloc-samba4.so
```
