From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Wed, 05 May 2021 05:05:16 +0000
Message-ID: <121532.c832413047@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-832413047
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The main issue being that there is a lack of distinction between the partition (filesystem image) and the disk image. There is also a lack of separation of issues with the boot scheme and the partition scheme.

Agreed, but... in practice, I think it's okay to be a little opinionated here by optimizing for the common usecase. Which, by my perception, is making an image that's burnt to a flash drive or SD card or cloud disk, and letting the automatic expansion of the last partition handle the discrepancy.  If someone just wants to burn a custom built NixOS image to a disk with `dd` rather than going through the trouble of using the ISO installer, it should mainly just work. Having a helper that lets you set the boot/swap partition sizes and just letting the root expand to fill the medium accomplishes this goal pretty well.

I think there's definite value in the distinction between the disk and individual partitions, but how this interface _ends up_ being used pretty often is someone asking to build a disk image that's going to be smaller than the disk. And, while the interface is crufty and inflexible and pretty incorrect, the end goal ends up being accomplished pretty nicely for, e.g., nixos-generators.

And yeah, the basic idea was an iterative but also backwards compatible change as @Lassulus suggests. Even though I wasn't sure about the interface to begin with.
