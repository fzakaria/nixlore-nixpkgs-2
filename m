From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Mon, 03 Apr 2023 02:04:45 +0000
Message-ID: <224090.rc1155425598@nixpkgs.nixlore.dev>
In-Reply-To: <224090.patch.e8210b1596ce@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.patch.e8210b1596ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1155425598
X-GitHub-Login: NickCao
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

Just use `wrapProgram`?
