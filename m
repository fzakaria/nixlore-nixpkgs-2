From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 05:00:42 +0000
Message-ID: <222273.rc1144231043@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1144231043
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +  # A typo in setup.py?
> +  + ''
> +    substituteInPlace python/setup.py \
> +      --replace '"tests"' '"test"'
> +  ''
> +  # Circular dependency, cf. https://github.com/openai/triton/issues/1374
> +  + ''
> +    substituteInPlace python/setup.py --replace '"torch",' ""

The Python package docs recommend removing circular dependencies (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-solve-circular-dependencies-how-to-solve-circular-dependencies), but they don't say how... just today in the `torch-bin` 2.0 PR I recommended this be done through the `pythonRemoveDeps` hook (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook): https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1478594840

What are your thoughts on doing that vs. the `substituteInPlace` approach?
