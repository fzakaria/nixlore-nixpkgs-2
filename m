From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Mon, 08 Feb 2021 02:23:42 +0000
Message-ID: <112264.rc571746747@nixpkgs.nixlore.dev>
In-Reply-To: <112264.rc571637240@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev> <112264.rc571637240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#discussion_r571746747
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

I'm perfectly find with that. How about the `memHierarchy` one though? I feel that should be something very easy for the end-user to override. I'm just not sure how to best go about that.
