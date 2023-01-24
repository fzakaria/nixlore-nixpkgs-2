From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:30:28 +0000
Message-ID: <212328.rc1085581957@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1084973711@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1084973711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085581957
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

That's not what I meant, `src/third_party/boringssl`'s fetch will never have `src` already inside of it because we have to fetch `src/third_party/boringssl/src` ourselves.
