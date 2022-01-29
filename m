From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: compile optimized assembly code for x86_64
Date: Sat, 29 Jan 2022 18:59:26 +0000
Message-ID: <157305.c1024967809@nixpkgs.nixlore.dev>
In-Reply-To: <157305@nixpkgs.nixlore.dev>
References: <157305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157305#issuecomment-1024967809
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparison.

Before:
```
7-Zip (z) 21.07 (x64) : Copyright (c) 1999-2021 Igor Pavlov : 2021-12-26
 64-bit locale=pt_BR.UTF-8 Threads:6

Scanning the drive for archives:
1 file, 207936691 bytes (199 MiB)

Extracting archive: [GDI] Capcom vs. SNK 2 - Millionaire Fighting 2001 (JP)(en).7z

WARNINGS:
There are data after the end of archive

--
Path = [GDI] Capcom vs. SNK 2 - Millionaire Fighting 2001 (JP)(en).7z
Type = 7z
WARNINGS:
There are data after the end of archive
Physical Size = 207936653
Tail Size = 38
Headers Size = 279
Method = LZMA:24
Solid = +
Blocks = 1

Everything is Ok

Archives with Warnings: 1

Warnings: 1
Files: 4
Size:       1188202263
Compressed: 207936691
7zz x   10.83s user 0.40s system 98% cpu 11.439 total
```

After:
```
7-Zip (z) 21.07 (x64) : Copyright (c) 1999-2021 Igor Pavlov : 2021-12-26
 64-bit locale=pt_BR.UTF-8 Threads:6, ASM

Scanning the drive for archives:
1 file, 207936691 bytes (199 MiB)

Extracting archive: [GDI] Capcom vs. SNK 2 - Millionaire Fighting 2001 (JP)(en).7z

WARNINGS:
There are data after the end of archive

--
Path = [GDI] Capcom vs. SNK 2 - Millionaire Fighting 2001 (JP)(en).7z
Type = 7z
WARNINGS:
There are data after the end of archive
Physical Size = 207936653
Tail Size = 38
Headers Size = 279
Method = LZMA:24
Solid = +
Blocks = 1

Everything is Ok

Archives with Warnings: 1

Warnings: 1
Files: 4
Size:       1188202263
Compressed: 207936691
/nix/store/g95spkz5s5vdx3yvzrjaq1hvpbhr8snp-7zz-21.07/bin/7zz x   6.87s user 0.40s system 98% cpu 7.395 total
```
