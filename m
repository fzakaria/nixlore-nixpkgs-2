From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical ISO image may be lacking mtools
Date: Fri, 30 Jul 2021 18:03:52 +0000
Message-ID: <132094.c890062946@nixpkgs.nixlore.dev>
In-Reply-To: <132094@nixpkgs.nixlore.dev>
References: <132094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132094#issuecomment-890062946
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unclear from this description what the underlying problem is.

`mtools` may be needed for `gparted` to do some operations on FAT32, but not for formatting. Though yeah, making `gparted` maximally useful on the graphical iso is a good thing to consider doing.

Depending on when during the build the *"unable to build, disc was probably full"* error happened, it could mean either that the root filesystem was full, or, possibly, that the boot partition (assuming ESP at `/boot`) was full when installing the new generation.

Either of these problems have different resolutions, and don't require `mtools`.

Though, the instructions for partitioning and formatting shouldn't have required `mtools` either. Which is what confuses me. Was it required for `gparted` and rather than using `parted` (no G) you preferred to use `gparted` to setup your partitions? (Which would be perfectly valid.)
