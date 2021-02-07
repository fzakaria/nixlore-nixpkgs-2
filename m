From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Sun, 07 Feb 2021 17:38:50 +0000
Message-ID: <112264.rc571651973@nixpkgs.nixlore.dev>
In-Reply-To: <112264.rc571637240@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev> <112264.rc571637240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#discussion_r571651973
X-GitHub-Login: ravenjoad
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

For `memHierarchy`, yes. If you want to tailor the build more specifically for *your* computer's cache layout, then you will definitely want to override it. In `all-packages.nix`, there is a default parameter argument of 
```nix
memHierarchy = "L3:16/64/8192K,L2:16/64/2048K,L1:8/64/16K";
```
This set of memory layout compilation configurations were taken from OpenSuSe's build systems. That configuration is good enough for most regular users of this library. But, if a person *really* wants to fine-tune it to their CPU, I left `memHierarchy` like that to be overwritten.

`zlib` is like that only because it's an optional dependency. The library/program can run without it just fine, it just can't be configured to use the library.
