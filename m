From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Fri, 12 Nov 2021 14:22:11 +0000
Message-ID: <142860.rc748323974@nixpkgs.nixlore.dev>
In-Reply-To: <142860.patch.ed83ff9bc982@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.patch.ed83ff9bc982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r748323974
X-GitHub-Login: aszlig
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

What's the reason behind this? Just because Hydra is building with musl doesn't necessarily mean that the glob can't fail on other platforms or C libraries.
