From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Sun, 05 Feb 2023 17:01:16 +0000
Message-ID: <214385.rc1096740125@nixpkgs.nixlore.dev>
In-Reply-To: <214385.rc1096595504@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.rc1096595504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1096740125
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -37,11 +39,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "spice";
> -  version = "0.15.0";
> +  version = "0.15.1";
>  
> -  src = fetchurl {
> +  src = fetchzip {

I prefer having the source files directly than some tarball that needs to be unpacked first. Makes unpackPhase faster and more efficient, especially with reflinks.

The tarball will be gc'd anyways.
