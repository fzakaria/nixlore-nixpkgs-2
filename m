From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Fri, 11 Aug 2023 08:19:36 +0000
Message-ID: <212328.rc1291042820@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1291042820
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +        for pkgconfig in $(find $buildInput/share/pkgconfig -name '*.pc'); do
> +          cp --no-preserve=mode,ownership $pkgconfig $out/usr/share/pkgconfig/$(basename $pkgconfig)
> +          sed -i "s|prefix=/.*|prefix=$out/usr|g" $out/usr/share/pkgconfig/$(basename $pkgconfig)
> +          sed -i "s|includedir=.*|includedir=$out/usr/include|g" $out/usr/share/pkgconfig/$(basename $pkgconfig)
> +        done
> +      fi
> +
> +      ln -sf $buildInput $out/nix/store/

this seems a bit weird. Can we get a comment on why this is putting files into $out/nix/store instead of just $out?
