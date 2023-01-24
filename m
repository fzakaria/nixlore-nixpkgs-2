From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 08:57:58 +0000
Message-ID: <212328.rc1084973711@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1084973711
X-GitHub-Login: milahu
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

why so complicated?

ideally just symlink the sources (read-only)

```
        mkdir -p $(dirname $out/${name})
        ln -s -v ${src} $out/${name}
```

... but this breaks with boringssl

```
'/nix/store/cn9amfxr1j75qfhzj5d61fj6ml18yrxg-flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/third_party/boringssl' -> '/nix/store/m98kr2c96cc9i6ms8hfxp889ysyvrxlr-source'
ln: failed to create symbolic link '/nix/store/cn9amfxr1j75qfhzj5d61fj6ml18yrxg-flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/third_party/boringssl/src': Permission denied
```

so ...

```
mkdir -p $(dirname $out/${name})
cp -r ${src} $out/${name}
chmod -R +w $out/${name}
```
