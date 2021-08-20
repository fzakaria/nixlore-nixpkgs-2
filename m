From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 10:49:44 +0000
Message-ID: <133539.rc692853709@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc692845483@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc692845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692853709
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/POT/default.nix b/pkgs/development/python-modules/POT/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  nativeBuildInputs = [ numpy cython ];
> +  propagatedBuildInputs = [ numpy scipy ]
> +    ++ lib.optionals enableGPU [ cupy ]
> +    ++ lib.optionals enableDimensionalityReduction [ pymanopt autograd ];
> +  checkInputs = [ matplotlib scikit-learn pytestCheckHook ];
> +
> +  preCheck = ''
> +    rm -r ot

Python prioritizes importing packages from the current directory even when PYTHONPATH is set. It leads to importing the module from the build directory, not the one installed in nix store. Usually it doesn't matter, but in case of compiled Cython modules they're present only in nix store. One of solutions is to remove the "incorrect" module from the build directory (`ot` is the top-level package name in POT). Relevant discussion: https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207 . Will add a comment to the expression.
