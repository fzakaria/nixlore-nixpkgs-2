From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compiller mismatch, bootstrap is leaking into stdenv
Date: Sat, 14 Nov 2026 20:35:20 +0000
Message-ID: <123467.c6883828075@nixpkgs.nixlore.dev>
In-Reply-To: <123467@nixpkgs.nixlore.dev>
References: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467#issuecomment-6883828075
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this is no longer an issue:

```console
$ objdump -s --section .comment $(nix eval nixpkgs#stdenv.cc.libc.outPath --raw)/lib/ld-linux-x86-64.so.2

/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2:     file format elf64-x86-64

Contents of section .comment:
 0000 4743433a 2028474e 55292031 362e322e  GCC: (GNU) 16.2.
 0010 3000                                 0.              
```
