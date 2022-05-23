From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: fix cross-compilation
Date: Mon, 23 May 2022 16:38:44 +0000
Message-ID: <173736.rc879670350@nixpkgs.nixlore.dev>
In-Reply-To: <173736.rc879653739@nixpkgs.nixlore.dev>
References: <173736@nixpkgs.nixlore.dev> <173736.rc879653739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173736#discussion_r879670350
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/html-tidy/default.nix b/pkgs/tools/text/html-tidy/default.nix
> @@ -11,9 +11,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZMz0NySxzX2XHiqB8f5asvwjIG6kdIcq8Gb3EbAxBaU=";
>    };
>  
> -  nativeBuildInputs = [ cmake libxslt/*manpage*/ ];
> +  # https://github.com/htacg/tidy-html5/pull/1036
> +  patches = (fetchpatch {

Yes, agree, should be fixed on next update.
Just in case, we have some other occurances:
```
$ find pkgs -name "*.nix" | xargs cat | grep "patches = (fetch\|patches = fetch" | wc -l
12
```
