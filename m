From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.6.0 -> 0.7.1
Date: Thu, 03 Dec 2020 22:49:49 +0000
Message-ID: <105086.rc535702637@nixpkgs.nixlore.dev>
In-Reply-To: <105086.patch.6ece880befec@nixpkgs.nixlore.dev>
References: <105086@nixpkgs.nixlore.dev> <105086.patch.6ece880befec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105086#discussion_r535702637
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -21,12 +21,27 @@ llvmPackages.stdenv.mkDerivation rec {
> [...]
> -    export HOME=$TMPDIR;
> +    export HOME=$TMPDIR
>    '';
>  
>    checkPhase = ''
>      runHook preCheck
> -    ./zig test $src/test/stage1/behavior.zig
> +    ./zig build -Dskip-non-native \

why not `./zig build test -Dskip-non-native` ? It runs all the tests below.

also you can speed things up considerably if you are willing to skip release tests: `-Dskip-release`
