From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix installation on macOS
Date: Sun, 16 Aug 2020 08:31:30 +0000
Message-ID: <95510.rc471083727@nixpkgs.nixlore.dev>
In-Reply-To: <95510.rc471058995@nixpkgs.nixlore.dev>
References: <95510@nixpkgs.nixlore.dev> <95510.rc471058995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95510#discussion_r471083727
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -19,8 +19,13 @@ stdenv.mkDerivation {
> [...]
>      cp ../{unix,generic}/*.h $out/include
> +  ''
> +  + stdenv.lib.optionalString (stdenv.isLinux) ''
>      ln -s $out/lib/libtk${tcl.release}.so $out/lib/libtk.so
>    ''
> +  + stdenv.lib.optionalString (stdenv.isDarwin) ''
> +    ln -s $out/lib/libtk${tcl.release}.dylib $out/lib/libtk.dylib
> +  ''

Thanks for pointing that out. I wasn't aware of extensions.sharedLibrary, but I felt kinda dirty implementing it the way I did ;)
