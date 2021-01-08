From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 08:51:39 +0000
Message-ID: <106031.c756632436@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-756632436
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Additional context)

I say "as much as I hate it" for the opaque firmware partition, because I would much prefer to not have it **at all**. The only reason it is there is because it is really hard to "simply dd" the firmware (u-boot) on the storage for raspberry pi, compared to other boards. This is because it requires a tangible partition, rather than arbitrary code at an arbitrary offset.

This "firmware" partition is a wart, I don't like it, and I'd much prefer to see only one partition, the rootfs.
