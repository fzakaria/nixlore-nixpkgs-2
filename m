From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Sun, 07 Feb 2021 15:48:07 +0000
Message-ID: <112264.rc571637070@nixpkgs.nixlore.dev>
In-Reply-To: <112264.patch.df310bb165cf@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev> <112264.patch.df310bb165cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#discussion_r571637070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "--enable-pkg-config-install"
> +    "--enable-matrix-types=all"
> +  ]
> +  ++ lib.optionals (zlib != null) [ "--with-zlib=${zlib}/lib/libz.so" ]
> +  ++ lib.optionals (memHierarchy != "") [ "--with-memhinfo=${memHierarchy}" ];
> +
> +  # Ensure C/Fortran code is position-independent.
> +  CFLAGS = [ "-fPIC" "-Ofast" ];

```suggestion
  NIX_CFLAGS_COMPILE = [ "-fPIC" "-Ofast" ];
```
