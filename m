From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtabmap: init at unstable-2022-02-07
Date: Sun, 13 Feb 2022 02:21:33 +0000
Message-ID: <158778.rc805229068@nixpkgs.nixlore.dev>
In-Reply-To: <158778.rc804622412@nixpkgs.nixlore.dev>
References: <158778@nixpkgs.nixlore.dev> <158778.rc804622412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158778#discussion_r805229068
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -90,6 +90,14 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  preFixup = ''
> +    for lib in $out/lib/libvtk*.so; do
> +      ln -s $lib $out/lib/"$(basename "$lib" | sed -e 's/-[[:digit:]]*.[[:digit:]]*//g')"
> +    done
> +
> +    cp -r $out/include/vtk-*/. $out/include

Done (:
