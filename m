From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libselinux: fix build with musl
Date: Wed, 14 Apr 2021 22:27:24 +0000
Message-ID: <119472.rc613626602@nixpkgs.nixlore.dev>
In-Reply-To: <119472.patch.8e065f0e2b5f@nixpkgs.nixlore.dev>
References: <119472@nixpkgs.nixlore.dev> <119472.patch.8e065f0e2b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119472#discussion_r613626602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>      "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
>    ];
> 
> +  prePatch = lib.optional stdenv.hostPlatform.isMusl ''
> +    sed -i 's,#include <unistd.h>,,g' src/procattr.c

Please use substituteInPlace.
