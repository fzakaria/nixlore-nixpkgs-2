From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 10:34:40 +0000
Message-ID: <133539.rc692845483@nixpkgs.nixlore.dev>
In-Reply-To: <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692845483
X-GitHub-Login: SuperSandro2000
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

Please comment what this is.
