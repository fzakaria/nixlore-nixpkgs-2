From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move --enable-deterministic-archives flag into GNU wrapper
Date: Fri, 17 Sep 2021 18:17:50 +0000
Message-ID: <138289.rc711261759@nixpkgs.nixlore.dev>
In-Reply-To: <138289.rc711255454@nixpkgs.nixlore.dev>
References: <138289@nixpkgs.nixlore.dev> <138289.rc711255454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138289#discussion_r711261759
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -286,7 +286,9 @@ in with passthru; stdenv.mkDerivation {
>    CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
>    LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);
>    LIBS = "${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
> -  NIX_LDFLAGS = optionalString (stdenv.isLinux && !stdenv.hostPlatform.isMusl) "-lgcc_s" + optionalString stdenv.hostPlatform.isMusl "-lgcc_eh";
> +  NIX_LDFLAGS =
> +    optionalString (stdenv.isLinux && !stdenv.hostPlatform.isMusl && !(stdenv.hostPlatform.useLLVM or false)) "-lgcc_s"
> +    + optionalString (stdenv.hostPlatform.isMusl && !(stdenv.hostPlatform.useLLVM or false)) "-lgcc_eh";

fair enough, I just hacked this together earlier. I think `stdenv.isLinux && stdenv.cc.isGNU` can be simplified to just `stdenv.cc.isGNU` in practice? Hard to tell whether there is actual merit to the `isLinux` thing or it was just a case of not darwin.
