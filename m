From: "NetForceExplorer" <NetForceExplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Sat, 14 Aug 2021 23:46:06 +0000
Message-ID: <134067.rc689005360@nixpkgs.nixlore.dev>
In-Reply-To: <134067.rc688995386@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.rc688995386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r689005360
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        ./configure --enable-grace-home=$out \
> +                    --prefix=$out \
> +                    --disable-debug \
> +                    --with-bundled-t1lib=yes
> +    '';
> +
> +    buildPhase = ''
> +        NIX_CFLAGS_COMPILE="-Wno-implicit-function-declaration -Wno-format-security $NIX_CFLAGS_COMPILE"

Performing further error checking, we can ignore -Wno-implicit-function-declaration. The crashing binary is only produced if clang is used.  But the -Wno-format-security is still necessary for a successful build due to the format strings. I deleted the build phase overwrite but what is the preferred way of setting of setting cflags?

Now I use:
`NIX_CFLAGS_COMPILE=-Wno-format-security `

Thank you for your patience.
