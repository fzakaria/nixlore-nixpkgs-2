From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 26 Oct 2021 19:24:42 +0000
Message-ID: <142860.rc736851580@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736611076@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736611076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r736851580
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation (rec {
>      # Darwin; others time it installs as a .dylib.  I haven't yet figured out
>      # what causes this difference.
>    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    for file in $out/lib/*.so* $out/lib/*.dylib* ; do
> +    for file in $out/lib/*.dylib* ; do

You dropped the trailing `*`, which is presumably important to get all of `libz.so`, `libz.so.1`, `libz.so.1.2.11`.

The `jww (2015-01-06)` comment immediately above this suggests that something more complicated is going on. The comment could be wrong (in which case it should be deleted), but some investigation may be required to determine whether this is the case.
