From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 17:29:08 +0000
Message-ID: <120009.rc618604703@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617363933@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617363933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618604703
X-GitHub-Login: cole-h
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

Also note that they get installed as the real file (e.g. not a symlink in `result/lib/python3.8/site-packages/extractcode_libarchive/lib`). But rather than create more commit churn, I'd like to leave as-is (symlinking before build).
