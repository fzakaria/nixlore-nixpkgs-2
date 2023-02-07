From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 12:58:11 +0000
Message-ID: <215056.rc1098626397@nixpkgs.nixlore.dev>
In-Reply-To: <215056.rc1098163922@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.rc1098163922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098626397
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
> @@ -33,7 +34,7 @@ let
>      else null;
>  in
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: with finalAttrs; {

I was replacing `rec` with `with`, but I can do a second pass and get rid of the `with` I suppose.
