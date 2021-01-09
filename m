From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sat, 09 Jan 2021 15:24:47 +0000
Message-ID: <108860.rc554438668@nixpkgs.nixlore.dev>
In-Reply-To: <108860.patch.ca7b35d2d9c2@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev> <108860.patch.ca7b35d2d9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#discussion_r554438668
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -34,6 +34,7 @@ with lib;
>        {
>          what = "tmpfs";
>          where = "/tmp";
> +        type = "tmpfs";
>          mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" ];

This is where we differ from upstream: we don't have an inode limit, whereas upstream does:

https://github.com/systemd/systemd/blob/4d484e14bb9864cef1d124885e625f33bf31e91c/units/tmp.mount#L25
