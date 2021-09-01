From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Wed, 01 Sep 2021 00:40:01 +0000
Message-ID: <136103.rc699762609@nixpkgs.nixlore.dev>
In-Reply-To: <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.patch.b3fd09e93b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r699762609
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [ sqlite ];
> +
> +  dontConfigure = true;
> +  dontInstall = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ./build.sh --local --trust yes --install-dir "$out" ${if stdenv.isDarwin then "clang" else "g++"}

```suggestion
    ./build.sh --local --trust yes --install-dir "$out" "$CXX"
```
