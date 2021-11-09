From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 09 Nov 2021 11:24:36 +0000
Message-ID: <142860.rc745523474@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736611076@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736611076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r745523474
X-GitHub-Login: sternenseemann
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

Aren't darwin dylib versions *before* the `.dylib` and not after like on linux? Remember seeing something like that, but not a 100% sure.
