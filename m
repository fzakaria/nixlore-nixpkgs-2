From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Mon, 03 Apr 2023 04:57:29 +0000
Message-ID: <224090.rc1155481274@nixpkgs.nixlore.dev>
In-Reply-To: <224090.rc1155425598@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.rc1155425598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1155481274
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -56,21 +59,36 @@ let
> [...]
>        echo -n "${version}" > version
>  
> -      rm -r bin/cache/{artifacts,dart-sdk,downloads}
> -      rm bin/cache/*.stamp
> +      rm -r bin/cache/dart-sdk
> +    '';
> +
> +    postFixup = ''

Originally I did try using `wrapProgram`, but didn't succeed as it behaved unexpectedly(such as pointing to incorrect files) and didn't wrap the program.
Additionally, this line `export PUB_CACHE=\''${PUB_CACHE:-"\$HOME/.pub-cache"}\` might be difficult to add with `wrapProgram`.

Maybe someone else will have better luck with `wrapProgram`, but that's my experience..
