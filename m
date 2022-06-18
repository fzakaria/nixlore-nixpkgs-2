From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Sat, 18 Jun 2022 07:52:43 +0000
Message-ID: <177963.c1159389802@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1159389802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ephemeral rootfs

Awesome.

> un-overridable since it's imperative to the way nixosTest works (afaict).

There's `virtualisation.useNixStoreImage`, which puts the relevant store paths in a disk image instead. I wouldn't recommend putting disk images in the store like that, but that's another option. Perhaps we could add an alternative to this. Variations on this could run the activation script as well, or build the image at the last minute, although both of those will be slower.

> I've hacked up a quick patch

I don't think we can change the default to one that disappears when user modules set it at the default priority.
It would break configurations like those in the `bees`, `ec2`, `glusterfs` and other tests.
To discard the default in your own configuration, you could use `lib.mkForce` instead.
Another small thing is to switch from `nixosTest` to the glue that the other tests use.
Feel free to open that PR.
