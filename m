From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 09 Nov 2021 11:39:01 +0000
Message-ID: <142860.rc745533299@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736611076@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736611076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r745533299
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

this is what this ressource seems to say https://books.google.ca/books?id=09xjqE4nvqAC&pg=PA225&lpg=PA225&dq=darwin+dylib+file+name&source=bl&ots=e4DfeLefgk&sig=ACfU3U3E1uhgDgAjj8fobgh8pPn_ok6_wQ&hl=en&sa=X&ved=2ahUKEwjT0fu8mIv0AhXkqXIEHZgDDqcQ6AF6BAgfEAM#v=onepage&q=darwin%20dylib%20file%20name&f=false
I think in this case, the * at the end doesn't do anything. I could try to remove it.
