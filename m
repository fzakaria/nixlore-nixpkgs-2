From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-squashfs,make-iso9660-image: use `__structuredAttrs`
Date: Thu, 11 May 2023 09:55:43 +0000
Message-ID: <214373.rc1190929769@nixpkgs.nixlore.dev>
In-Reply-To: <214373.patch.ea81a2465eee@nixpkgs.nixlore.dev>
References: <214373@nixpkgs.nixlore.dev> <214373.patch.ea81a2465eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214373#discussion_r1190929769
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
> @@ -47,16 +47,16 @@ assert usbBootable -> isohybridMbrImage != "";
>  
>  stdenv.mkDerivation {
>    name = isoName;
> -  builder = ./make-iso9660-image.sh;
> +  __structuredAttrs = true;
> +
> +  buildCommand = builtins.readFile ./make-iso9660-image.sh;

Can we use `buildCommandPath`?
