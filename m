From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Tue, 22 Nov 2022 08:19:28 +0000
Message-ID: <202310.rc1028999747@nixpkgs.nixlore.dev>
In-Reply-To: <202310.rc1028945204@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev> <202310.rc1028945204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#discussion_r1028999747
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
> @@ -1,41 +1,62 @@
> -{ lib, gccStdenv, fetchurl
> -, which
> -, attr, e2fsprogs
> -, curl, libargon2, librsync, libthreadar
> -, gpgme, libgcrypt, openssl
> -, bzip2, lz4, lzo, xz, zlib
> -, CoreFoundation

No, I wanted to leave something like this variant:
```
args @ { lib, gccStdenv, fetchzip, which
  , attr, e2fsprogs # packages used only in linux
  , curl, libargon2, librsync, libthreadar # libraries
  , gpgme, libgcrypt, openssl # encryption libraries
  , bzip2, lz4, lzo, xz, zlib # compression libraries
```
Can be left without comments.
