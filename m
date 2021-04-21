From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:39:41 +0000
Message-ID: <120009.rc617363933@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617363933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp ${lib.getLib libarchive}/lib/libarchive.so libarchive.so
> +    cp ${lib.getLib libb2}/lib/libb2.so libb2-la3511.so.1
> +    cp ${lib.getLib bzip2}/lib/libbz2.so libbz2-la3511.so.1.0
> +    cp ${lib.getLib expat}/lib/libexpat.so libexpat-la3511.so.1
> +    cp ${lib.getLib lz4}/lib/liblz4.so liblz4-la3511.so.1
> +    cp ${lib.getLib lzma}/lib/liblzma.so liblzma-la3511.so.5
> +    cp ${lib.getLib zlib}/lib/libz.so libz-la3511.so.1
> +    cp ${lib.getLib zstd}/lib/libzstd.so libzstd-la3511.so.1

This will only work on Linux. Adjust `meta.platforms`.

However, copying those libraries doesn't seem like a good solution. We should link to them.
