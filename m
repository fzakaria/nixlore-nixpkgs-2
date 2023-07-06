From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:13:02 +0000
Message-ID: <217428.rc1253806437@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200866741@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200866741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253806437
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/emscripten.nix b/pkgs/development/compilers/emscripten/emscripten.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    for b in em++ em-config emar embuilder.py emcc emcmake emconfigure emmake emranlib emrun emscons emsize; do
> +      makeWrapper $appdir/$b $out/bin/$b \
> +        --set NODE_PATH ${nodeModules} \
> +        --set EM_EXCLUSIVE_CACHE_ACCESS 1 \
> +        --set PYTHON ${python3}/bin/python \
> +        --set PYTHONPATH '${python3Packages.makePythonPath [ python3Packages.requests ]}'

Is there an advantage to this? #211340 suggests that we should

> Discourage using package sets like python3.pkgs "directly"
