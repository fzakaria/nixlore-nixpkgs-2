From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Thu, 19 Aug 2021 17:05:05 +0000
Message-ID: <134067.rc692325968@nixpkgs.nixlore.dev>
In-Reply-To: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r692325968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ++ lib.optionals stdenv.cc.isClang [ "-Wno-implicit-function-declaration" "-O1" ];
> +
> +  preConfigure = ''configureFlags="$configureFlags --enable-grace-home=$out"'';
> +
> +  configureFlags = [
> +    "--disable-debug"
> +    "--with-bundled-t1lib=yes"
> +  ];

```suggestion
  configureFlags = [
    "--disable-debug"
    "--enable-grace-home=${placeholder "out"}"
    "--with-bundled-t1lib=yes"
  ];
```
