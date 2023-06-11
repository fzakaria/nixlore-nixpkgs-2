From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.os-prober: fix
Date: Sun, 11 Jun 2023 20:29:09 +0000
Message-ID: <237235.rc1225918972@nixpkgs.nixlore.dev>
In-Reply-To: <237235.rc1225912576@nixpkgs.nixlore.dev>
References: <237235@nixpkgs.nixlore.dev> <237235.rc1225912576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237235#discussion_r1225918972
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -8,7 +8,7 @@ let
>        ${parted}/bin/parted --script /dev/vda mklabel msdos
>        ${parted}/sbin/parted --script /dev/vda -- mkpart primary ext2 1M -1s
>        mkdir /mnt
> -      ${e2fsprogs}/bin/mkfs.ext4 /dev/vda1

I don't know, except that mkfs.ext4 didn't used to enable it by default (or support it at all), and now it does.
