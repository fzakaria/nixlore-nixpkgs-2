From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Thu, 19 Aug 2021 15:12:36 +0000
Message-ID: <134067.rc692208113@nixpkgs.nixlore.dev>
In-Reply-To: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r692208113
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  NIX_CFLAGS_COMPILE = [ "-Wno-format-security" ]
> +    ++ lib.optionals stdenv.cc.isClang [ "-Wno-implicit-function-declaration" "-O1" ];
> +
> +  preConfigure = ''configureFlags="$configureFlags --enable-grace-home=$out"'';
> +
> +  configureFlags = [

Use ripgrep to search nixpkgs, you'll find the answer to your question
