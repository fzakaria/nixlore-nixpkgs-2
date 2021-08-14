From: "NetForceExplorer" <NetForceExplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Sat, 14 Aug 2021 22:17:44 +0000
Message-ID: <134067.rc688998072@nixpkgs.nixlore.dev>
In-Reply-To: <134067.rc688995386@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.rc688995386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r688998072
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

-Wno-implicit-function-declaration is indeed necessary. While it does not stop the built processes, the binary crashes directly after startup.

-Wno-format-security is required for a successful built. Grace does not implement format strings correctly. Example error message:

objects.c:960:22: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
