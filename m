From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openems: init at unstable-2020-02-15
Date: Tue, 13 Oct 2020 18:53:34 +0000
Message-ID: <99880.rc504184355@nixpkgs.nixlore.dev>
In-Reply-To: <99880.patch.fd6fd28d1f48@nixpkgs.nixlore.dev>
References: <99880@nixpkgs.nixlore.dev> <99880.patch.fd6fd28d1f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99880#discussion_r504184355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openems/default.nix b/pkgs/development/python-modules/python-openems/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    csxcad
> +    python-csxcad
> +    numpy
> +    h5py
> +  ];
> +
> +  setupPyBuildFlags = "-I${openems}/include -L${openems}/lib -R${openems}/lib";
> +

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
