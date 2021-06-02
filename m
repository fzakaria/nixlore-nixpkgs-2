From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Wed, 02 Jun 2021 16:18:05 +0000
Message-ID: <125380.c853164524@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853164524
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://dr-emann.github.io/squashfs/ the mismatches in the header are:

* root_inode_ref | u64(InodeRef) | A reference to the inode of the root directory of the archive
* bytes_used | u64 | The number of bytes used by the  archive. Because squashfs archives are often padded to 4KiB, this can  often be less than the file size
* id_table_start | u64 | The byte offset at which the id table starts
* xattr_id_table_start | u64 | The byte offset at which the xattr id table starts

Interestingly the files are both 649719808 bytes long, though.
