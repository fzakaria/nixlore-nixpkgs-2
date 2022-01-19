From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 19 Jan 2022 13:37:23 +0000
Message-ID: <120479.rc787751218@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc636040319@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc636040319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r787751218
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ffmpeg_4
> +    xdg-utils
> +
> +    (texlive.combine manim-tinytex)
> +  ];
> +
> +  # no tests included with PyPi package. TODO: use github repo as source and
> +  # include tests

It might be just a matter of passing `format = "pyproject";` to buildPythonApplication, adding `poetry-core` to `nativeBuildInputs` and unpinning dependencies. I agree it should be done in a separate PR, though.
