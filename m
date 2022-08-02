From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Tue, 02 Aug 2022 21:30:54 +0000
Message-ID: <183949.rc936043620@nixpkgs.nixlore.dev>
In-Reply-To: <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r936043620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
> @@ -19,26 +19,67 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ perl ] ++ (if !stdenv.isDarwin then [
> -    fontconfig
> -    freetype # fontsrv wants ft2build.h
> -    libX11
> -    libXext
> -    libXt
> -    xorgproto
> +  buildInputs = [ perl which ed ] ++ (if !stdenv.isDarwin then [

Maybe `which` and `ed` are not used in the runtime, so you can put them in `nativeBuildInputs`.
