From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 10:58:23 +0000
Message-ID: <212328.rc1085120912@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1084973711@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1084973711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085120912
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

> why so complicated?

because `cp -r ${src} $out/${name}` breaks when the folder `$out/${name}` exists...

could be solved with `rsync` but this is simpler

pkgs/development/libraries/flutter-engine/package.nix

```sh
    ## FIXME: instead of patching a bunch of binaries, maybe we copy from nixpkgs?  
    installPhase = ''
      mkdir $out
      # copy files and make them writable. "copy read write"
      function cprw {
        # TODO: do we really need "cp -P"?
        if [ -d "$1" ]; then
          mkdir -p "$2"   
          (
            shopt -s dotglob
            cp -r -P "$1/"* "$2"
          )
        else   
          mkdir -p "$(dirname "$2")"
          cp -P "$1" "$2"
        fi
        chmod -R +w "$2"
      }
      cprw $buildroot $out/src
      cprw $src $out/src/flutter

      ${concatStringsSep "\n" (attrValues (mapAttrs (name: src: ''
        cprw ${src} $out/${name}
      '') flutter-deps))}
```
