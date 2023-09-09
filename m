From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 01:03:17 +0000
Message-ID: <235226.rc1320447235@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259904361@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259904361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1320447235
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,64 +1,63 @@
> [...]
> -  # Tests use custom "ya" tool, not yet supported.
> -  dontUseSetuptoolsCheck = true;
> -  pythonImportsCheck = [ "catboost" ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # these arguments must set after bdist_wheel
> +    ${python.pythonForBuild.interpreter} setup.py bdist_wheel --no-widget --prebuilt-extensions-build-root-dir=${lib.getDev catboost}

I can't find it in `setuptoolsBuildHook`.
