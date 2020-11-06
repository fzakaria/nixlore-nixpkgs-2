From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: fix .pc file, add test
Date: Fri, 06 Nov 2020 14:28:50 +0000
Message-ID: <103005.rc518785864@nixpkgs.nixlore.dev>
In-Reply-To: <103005.rc518779247@nixpkgs.nixlore.dev>
References: <103005@nixpkgs.nixlore.dev> <103005.rc518779247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103005#discussion_r518785864
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/test/default.nix b/pkgs/development/libraries/science/math/mkl/test/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # Check regular Nix build.
> +    gcc $(pkg-config --cflags --libs mkl-dynamic-ilp64-seq) test.c -o test
> +
> +    # Clear flags to ensure that we are purely relying on options
> +    # provided by pkg-config.
> +    NIX_CFLAGS_COMPILE="" \
> +    NIX_LDFLAGS="" \
> +      gcc $(pkg-config --cflags --libs mkl-dynamic-ilp64-seq) test.c -o test

I don't know, I like the original formatting better, it sets apart the variables from the command.
