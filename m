From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 26 Oct 2021 15:39:26 +0000
Message-ID: <142860.rc736677412@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736611076@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736611076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r736677412
X-GitHub-Login: happysalada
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

Thank you for the review!
I don't understand what you mean here, if you can give me some more hints.
I only removed something here, I'm not the original author of the code. The original code seems to have bitrotted.
