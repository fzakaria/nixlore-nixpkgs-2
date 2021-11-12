From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Fri, 12 Nov 2021 17:35:53 +0000
Message-ID: <142860.rc748468830@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc748323974@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc748323974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r748468830
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -341,11 +341,12 @@ stdenv.mkDerivation {
>        echo "-no_uuid" >> $out/nix-support/libc-ldflags-before
>      ''
>  
> -    + ''
> +    + optionalString (!stdenv.targetPlatform.isMusl) ''

You are correct here, this needs more investigation to determine if it fails only on musl or on other platforms as well.
