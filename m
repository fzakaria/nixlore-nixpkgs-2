From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 11:54:16 +0000
Message-ID: <181863.rc923285572@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041716753@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041716753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923285572
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    chmod +w $out
> +    interpreter=$(echo ${pkgs.glibc.out}/lib/ld-linux*.so.2)
> +    libCairo=$out/eclipse/libcairo-swt.so
> +    chmod +w $out/rcptt
> +    patchelf --set-interpreter $interpreter $out/rcptt # [ -f $libCairo ]
> +    patchelf --set-rpath ${lib.makeLibraryPath [freetype fontconfig libX11 libXrender zlib glib-networking webkitgtk]} $out/rcptt
> +    productId=${pname}
> +    productVersion=${version}

```suggestion
```
