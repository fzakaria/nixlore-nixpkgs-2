From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: Fix: `resize2fs -M' can leave insufficient slack
Date: Mon, 31 May 2021 21:06:14 +0000
Message-ID: <125121.c851682086@nixpkgs.nixlore.dev>
In-Reply-To: <125121@nixpkgs.nixlore.dev>
References: <125121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125121#issuecomment-851682086
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How big is the uncompressed ext4 image before/after the change?

The uncompressed `.img` files always have exactly the same size, as the recipe does **not** truncate them to match the resized filesystem:

    unzstd /nix/store/q3q1zrw5dk5lhd8p87x209dipvchmxq9-nixos-sd-image-21.11pre-git-x86_64-linux.img/sd-image/nixos-sd-image-21.11pre-git-x86_64-linux.img.zst -o before.img

    unzstd /nix/store/5qnn1rp75b2qcvyyn504q4lbs1wjkfwk-nixos-sd-image-21.11pre-git-x86_64-linux.img/sd-image/nixos-sd-image-21.11pre-git-x86_64-linux.img.zst -o after.img

    ls -l before.img after.img

    # -r--r--r-- 1 dash users 2566414336  1. Jan 1970  after.img
    # -r--r--r-- 1 dash users 2566414336  1. Jan 1970  before.img

As for the `ext4` FS held in the second partition: I will check tomorrow with the `armv7l` image which exhibited the issue, as it turns out that on my current (`x86_64`) playground, `resize2fs -M` just says:

    resize2fs 1.45.5 (07-Jan-2020)
    The filesystem is already 616838 (4k) blocks long.  Nothing to do!

… which is not very representative.
