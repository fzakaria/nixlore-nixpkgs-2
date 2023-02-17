From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.manim: 0.16.0.post0 -> 0.17.2
Date: Fri, 17 Feb 2023 12:42:56 +0000
Message-ID: <212484.rc1109753770@nixpkgs.nixlore.dev>
In-Reply-To: <212484.rc1105179200@nixpkgs.nixlore.dev>
References: <212484@nixpkgs.nixlore.dev> <212484.rc1105179200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484#discussion_r1109753770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -106,15 +130,24 @@ in python3.pkgs.buildPythonApplication rec {
> [...]
>      ffmpeg
>      (texlive.combine manim-tinytex)
> +    xorg.xorgserver
>    ];
>  
> +  # fails like glcontext:
> +  # Exception: (standalone) glXChooseFBConfig failed
> +  doCheck = false;

Currently tests fail in initialization, so no tests can be run
