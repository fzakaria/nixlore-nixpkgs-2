From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.manim: 0.16.0.post0 -> 0.17.2
Date: Tue, 14 Feb 2023 00:57:13 +0000
Message-ID: <212484.rc1105179200@nixpkgs.nixlore.dev>
In-Reply-To: <212484.patch.6f38d510090f@nixpkgs.nixlore.dev>
References: <212484@nixpkgs.nixlore.dev> <212484.patch.6f38d510090f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484#discussion_r1105179200
X-GitHub-Login: strager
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

Could we disable individual tests (see line 152 and `failing_tests.nix`) instead of disabling all testing?
