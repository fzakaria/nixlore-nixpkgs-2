From: "plougher" <plougher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Wed, 02 Jun 2021 19:52:02 +0000
Message-ID: <125380.c853339599@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853339599
X-GitHub-Login: plougher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> < 00000020  91 16 7e 05 0c 00 00 00  ca e0 b9 26 00 00 00 00  |..~........&....|
>             | root_inode          |  | bytes_used          |
> < 00000030  c2 e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
>             | id_table_start      |  |xattr_id_table_start |
> < 00000040  ba b8 9d 26 00 00 00 00  b6 c4 a9 26 00 00 00 00  |...&.......&....|
>             | inode_table_start   |  |directory_table_start|
> < 00000050  9e 07 b8 26 00 00 00 00  74 dd b9 26 00 00 00 00  |...&....t..&....|
>             | fragment_table_start|  | export_table_start  |
> ---
> > 00000020  91 16 da 05 0c 00 00 00  f2 e0 b9 26 00 00 00 00  |...........&....|
> > 00000030  ea e0 b9 26 00 00 00 00  ff ff ff ff ff ff ff ff  |...&............|
> > 00000040  ba b8 9d 26 00 00 00 00  12 c5 a9 26 00 00 00 00  |...&.......&....|
> > 00000050  12 08 b8 26 00 00 00 00  9c dd b9 26 00 00 00 00  |...&.......&....|
> ```
>
> Am I reading this wrong?
> Would be missing:
>
> * inode_table_start | u64 | The byte offset at which the inode table starts
> * directory_table_start | u64 | The byte offset at which the directory table starts
> * fragment_table_start | u64 | The byte offset at which the fragment table starts
> * export_table_start | u64 | The byte offset at which the export table starts
>
> So we have changes on:
>
> * root_inode
> * bytes used
> * id_table_start
> * directory_table_start
> * fragment_table_start
> * export_table_start

Most of the above changes in value are probably irrelevant, and bogus.  This is because Squashfs is a compressed metadata filesystem where tables are packed on a byte basis.

Basically, when even only one thing changes, it changes the positions of everything else from that point on.  That in turn will cause differences in compression ratio, which will cause differences again, in a cascading knock-on effect.

The things you *can* tell from the hexdump are this:

1. The inode table start values are the same.  This means the data compressed to exactly the same size (you can tell this because the inode table is placed immediately after the data).   This means it is likely there is no data differences.
2. The directory_table_start in the second image is 92 bytes larger than in the first image.  This means the inode table compressed differently.

Everything from the fragment table start onwards will be different simply because of the inode table size difference.

The obvious question now is, why is the inode table size different?  There are lots of possible reasons.

The most likely reason is the inode table compressed differently because the inode contents *are* different.  Assuming the data hasn't changed, then anything related to where data is stored/size will be the same.   So it is probably file attributes which has changed.  Here it helps to think about what hasn't changed, because *that* hasn't changed in the headers

1. The number of inodes are the same.  This means the one filesystem hasn't hardlinked files, and the other stored them as duplicates.  Because then the inode count would be different.
2. The id (uid/gid) count is the same.  You can probably then rule out ownership changes.

This leaves mode and timestamps for regular files, plus symlink contents changing, device major/minor changes etc.

Basically, if the input to Mksquashfs changes, then it won't be reproducible.
