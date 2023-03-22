From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 14:03:21 +0000
Message-ID: <222537.rc1144867275@nixpkgs.nixlore.dev>
In-Reply-To: <222537.rc1144861898@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.rc1144861898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1144867275
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgourou/default.nix b/pkgs/development/libraries/libgourou/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, fetchurl, pugixml, updfparser, curl, openssl, libzip, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libgourou";
> +  version = "0.8.1";
> +
> +  src = fetchurl {

I have tried that before and unfortunately that doesn't result in automatic unpacking either.  
The problem is that the link/archive does include the archive type as an extension.

> trying https://indefero.soutade.fr/p/libgourou/source/download/v0.8.1/
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 80611    0 80611    0     0  29750      0 --:--:--  0:00:02 --:--:-- 29756
> unpacking source archive /build/v0.8.1
> do not know how to unpack source archive /build/v0.8.1
