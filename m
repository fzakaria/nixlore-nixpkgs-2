From: "Hansformer" <Hansformer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NTFS-3G and PROGS security fixes update
Date: Thu, 02 Sep 2021 12:44:09 +0000
Message-ID: <136457.rc701045271@nixpkgs.nixlore.dev>
In-Reply-To: <136457.rc700989723@nixpkgs.nixlore.dev>
References: <136457@nixpkgs.nixlore.dev> <136457.rc700989723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136457#discussion_r701045271
X-GitHub-Login: Hansformer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://tuxera.com/opensource/ntfs-3g_ntfsprogs-${version}.tgz";

After further investigation, it would make more sense to continue using the source package from tuxera.com.
The package comes with pregenerated autogen files which require additional packages such as libgcrypt unconditionally.
The compilation also depends on other autotools, whose handling implies big changes to this file.

Right now it works out of the box without any additional changes, so I would actually avoid the change of the source url.
