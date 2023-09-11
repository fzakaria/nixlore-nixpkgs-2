From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 11 Sep 2023 04:44:19 +0000
Message-ID: <244062.rc1320988234@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320988234
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +      --enable-shared=yes \
> +      --disable-static \
> +      --disable-allstatic \
> +      --enable-bambu \
> +      --disable-flopoco \
> +      --program-prefix="" \
> +      --program-suffix=""
> +  '';

```suggestion
  preConfigure = ''
    make -f Makefile.init
    mkdir -p ./build
    cd ./build
  '';
```

Move all the configure flags to `configureFlags = [ ...`

If it's really necessary to cd to a `build` directory then also add `configureScript = "../configure";`

If the platform flags are necessary then do `configurePlatforms = [ "build" "host" "target" ];`

`--disable-static` will be added by the default `configurePhase` automatically, `--prefix` too
