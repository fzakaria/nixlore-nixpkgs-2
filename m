From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Wed, 02 Jun 2021 17:27:27 +0000
Message-ID: <125380.c853241118@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853241118
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
< 00000020  91 16 7e 05 0c 00 00 00  ca e0 b9 26 00 00 00 00  |..~........&....|
            | root_inode          |  | bytes_used          |
< 00000030  c2 e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
            | id_table_start      |  |xattr_id_table_start |
< 00000040  ba b8 9d 26 00 00 00 00  b6 c4 a9 26 00 00 00 00  |...&.......&....|
            | inode_table_start   |  |directory_table_start|
< 00000050  9e 07 b8 26 00 00 00 00  74 dd b9 26 00 00 00 00  |...&....t..&....|
            | fragment_table_start|  | export_table_start  |
---
> 00000020  91 16 da 05 0c 00 00 00  f2 e0 b9 26 00 00 00 00  |...........&....|
> 00000030  ea e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
> 00000040  ba b8 9d 26 00 00 00 00  12 c5 a9 26 00 00 00 00  |...&.......&....|
> 00000050  12 08 b8 26 00 00 00 00  9c dd b9 26 00 00 00 00  |...&.......&....|
```
Am I reading this wrong?
Would be missing:
 - inode_table_start | u64 | The byte offset at which the inode table starts
 - directory_table_start | u64 | The byte offset at which the directory table starts
 - fragment_table_start | u64 | The byte offset at which the fragment table starts
 - export_table_start | u64 | The byte offset at which the export table starts

So we have changes on:
 - root_inode
 - bytes used
 - id_table_start
 - directory_table_start
 - fragment_table_start
 - export_table_start
