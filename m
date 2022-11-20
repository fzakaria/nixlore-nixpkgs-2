From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvterm: fix cross compilation
Date: Sun, 20 Nov 2022 13:04:36 +0000
Message-ID: <202044.rc1027286813@nixpkgs.nixlore.dev>
In-Reply-To: <202044.patch.e2ba7e6e9220@nixpkgs.nixlore.dev>
References: <202044@nixpkgs.nixlore.dev> <202044.patch.e2ba7e6e9220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202044#discussion_r1027286813
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvterm-neovim/default.nix b/pkgs/development/libraries/libvterm-neovim/default.nix
> @@ -17,8 +17,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ perl libtool ];
>  
> -  makeFlags = [ "PREFIX=$(out)" ]
> -    ++ lib.optional stdenv.isDarwin "LIBTOOL=${libtool}/bin/libtool";
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "LIBTOOL=${libtool}/bin/libtool"

Turns out this is also useful for cross compilation, since its does not harm native compilation, lets just have enabled by default.
