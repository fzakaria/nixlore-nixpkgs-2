From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Mon, 30 May 2022 20:45:40 +0000
Message-ID: <175358.rc885071694@nixpkgs.nixlore.dev>
In-Reply-To: <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r885071694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -1,18 +1,42 @@
> [...]
> +      sed -i '/googletest/d' third_party/CMakeLists.txt
> +    else
> +      cmakeFlagsArray=($cmakeFlagsArray -DBUILD_TESTS=0)
> +    fi
> +  '';
> +
> +  checkInputs = [ gtest lit nodejs filecheck ];
> +  checkPhase = "LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib python3 ../check.py $tests";

```suggestion
  checkPhase = ''
    LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib python3 ../check.py $tests
  '';
```
