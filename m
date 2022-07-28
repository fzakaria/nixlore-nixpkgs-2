From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 20:21:14 +0000
Message-ID: <180732.rc932635064@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932591568@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932635064
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl3w/default.nix b/pkgs/development/libraries/gl3w/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "skaslev";
> +    repo = pname;
> +    rev = "5f8d7fd191ba22ff2b60c1106d7135bb9a335533";
> +    hash = "sha256-qV/PZmaP5iCHhIzTA2bE4d1RMB6LzRbTsB5gWVvi9bU=";
> +  };
> +
> +  nativeBuildInputs = [ python3 cmake ];
> +  propagatedBuildInputs = [ libglvnd.dev libGLU.dev ];

This package builds to a header file, a C source file, and a CMake file. When you use that CMake library target in another project, it expects to be able to build the C file and link to both `OpenGL::GL` and `OpenGL::GLU` CMake targets (which is not an ideal way for them to do that but :woman_shrugging:)

If this is not the proper usage of `propagatedBuildInputs` (I understood it to ensure certain other things become a `buildInput` when this package is used as a `buildInput`), then I can remove it. We'll just need to make sure both of those packages are included when including gl3w in anything else

Thank you for the thorough review, by the way!
