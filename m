From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sun, 23 Aug 2020 16:37:26 +0000
Message-ID: <96014.rc475239384@nixpkgs.nixlore.dev>
In-Reply-To: <96014.rc475223655@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.rc475223655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475239384
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -31,11 +31,12 @@ stdenv.mkDerivation rec {
>      "--enable-pkgconfig"
>      "--with-default-locking-dir=/run/lock/lvm"
>      "--with-default-run-dir=/run/lvm"
> -    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"

I use it on static builds (one I use in initrd, to save space). Building udev/systemd static is ... quite challenging :) (or all the dependencies it pulls)
