From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Wed, 07 Sep 2022 18:39:35 +0000
Message-ID: <188345.rc965162992@nixpkgs.nixlore.dev>
In-Reply-To: <188345.rc960137362@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.rc960137362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r965162992
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    python3Packages.matplotlib
> +    python3Packages.psutil
> +    python3Packages.dill
> +  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Accelerate;
> +
> +  cmakeFlags = [
> +    "-DOPENTURNS_SYSCONFIG_PATH=$out/etc"
> +    "-DUSE_SPHINX=OFF"

I've enabled the DUSE_SPHINX flag. sphinxHook doesn't seem to work out of the box since it's not letting cmake configure Sphinx's config.py before it runs, so all it sees is config.py.in rather than config.py (trying to search for config.py in nix build directory generated with the -K flag gave nothing). According to [this file](https://github.com/openturns/openturns/blob/master/python/src/CMakeLists.txt) SPHINX_BIN_DIR should be generated somewhere...
