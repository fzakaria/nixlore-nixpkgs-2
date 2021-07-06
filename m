From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Tue, 06 Jul 2021 07:26:29 +0000
Message-ID: <108948.c874526850@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#issuecomment-874526850
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is good to see #107728 is merged.

> Looks like changes in #107728 will work only with unencrypted swap, so discards still should be enabled in in luks.

I suppose you can use LVM to create `swap` and `root` areas on a `cryptroot` LUKS partition and then use this to enable `discard` on both. `boot.initrd.luks.devices."cryptroot".allowDiscards = true;`

TRIM on LUKS should not be enabled by default as there are security implications. It is explained [here](http://asalor.blogspot.com/2011/08/trim-dm-crypt-problems.html). It should be up to the user.
