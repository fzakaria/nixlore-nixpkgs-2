From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:21:08 +0000
Message-ID: <212328.rc1085569026@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1084973711@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1084973711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085569026
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +        if [[ -d ${src} ]]; then
> +          mkdir -p $out/${name}
> +          cp -r -P --no-preserve=mode,ownership ${src}/* $out/${name}
> +          find ${src} -type f -name '.*' | xargs -I {} cp --no-preserve=mode,ownership {} $out/${name}
> +        else
> +          cp -P --no-preserve=mode,ownership ${src} $out/${name}
> +        fi
> +      '') flutter-deps))}

> because `cp -r ${src} $out/${name}` breaks when the folder `$out/${name}` exists...

This never will happen because of how `flutter-deps` is a set of attributes and because of the if directory function. The other sources also won't have the same directory name inside of each other.
