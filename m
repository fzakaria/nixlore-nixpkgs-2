From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Wed, 03 Aug 2022 14:33:11 +0000
Message-ID: <183949.rc936742138@nixpkgs.nixlore.dev>
In-Reply-To: <183949.rc936042660@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.rc936042660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r936742138
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
> @@ -19,26 +19,67 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace bin/9c \
>        --replace 'which uniq' '${which}/bin/which uniq'

This has existed for ages and is the one patch I spared in #183008. It's so `9c` can be used to build things other than p9p; see [osxsnarf] for an in-tree example.

[osxsnarf]: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/os-specific/darwin/osxsnarf/default.nix
