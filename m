From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Sun, 07 Feb 2021 15:49:15 +0000
Message-ID: <112264.rc571637240@nixpkgs.nixlore.dev>
In-Reply-To: <112264.patch.df310bb165cf@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev> <112264.patch.df310bb165cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#discussion_r571637240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "--enable-octave-testing"
> +    "--enable-sparse-blas-interface"
> +    "--enable-fortran-module-install"
> +    "--enable-pkg-config-install"
> +    "--enable-matrix-types=all"
> +  ]
> +  ++ lib.optionals (zlib != null) [ "--with-zlib=${zlib}/lib/libz.so" ]
> +  ++ lib.optionals (memHierarchy != "") [ "--with-memhinfo=${memHierarchy}" ];

Is there a use case when you would want to overwrite them? If not we can simplify this.

```suggestion
    "--enable-matrix-types=all"
    "--with-zlib=${zlib}/lib/libz.so"
    "--with-memhinfo=${memHierarchy}"
  ];
```
