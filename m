From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 04:31:12 +0000
Message-ID: <215056.rc1098163922@nixpkgs.nixlore.dev>
In-Reply-To: <215056.patch.f0636c60556e@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.patch.f0636c60556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098163922
X-GitHub-Login: figsoda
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

`with finalAttrs;` shouldn't be used with `finalAttrs.finalPackage`. if `finalAttrs` is too long, `self` could be an alternative
