From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Wed, 21 Jul 2021 13:01:07 +0000
Message-ID: <130663.rc673950106@nixpkgs.nixlore.dev>
In-Reply-To: <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673950106
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DPicoSAT_INCLUDE_DIR=${lib.getDev picosat}/include/picosat"
> +    "-DBtor2Tools_INCLUDE_DIR=${lib.getDev btor2tools}/include/btor2parser"
> +    "-DBtor2Tools_LIBRARIES=${lib.getLib btor2tools}/lib/libbtor2parser.so"

On Darwin, I got
```
make[2]: *** No rule to make target '/nix/store/yzn2n7pmf4iykqagq65nznm0jmyyqap8-btor2tools-1.0.0-pre_9831f9909fb283752a3d6d60d43613173bd8af42-lib/lib/libbtor2parser.so', needed by 'lib/libbitwuzla.dylib'.  Stop.                 
```

So this would be something like:
```
(if stdenv.isDarwin then "-DBtor2Tools_LIBRARIES=${lib.getLib btor2tools}/lib/libbtor2parser.dylib" else ...)
```
