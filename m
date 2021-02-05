From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbsphinx: 0.8.0 -> 0.8.1
Date: Fri, 05 Feb 2021 17:48:18 +0000
Message-ID: <112056.rc571143328@nixpkgs.nixlore.dev>
In-Reply-To: <112056.rc571137739@nixpkgs.nixlore.dev>
References: <112056@nixpkgs.nixlore.dev> <112056.rc571137739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112056#discussion_r571143328
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbsphinx/default.nix b/pkgs/development/python-modules/nbsphinx/default.nix
> @@ -30,7 +30,7 @@ buildPythonPackage rec {
>    ];
>  
>    checkPhase = ''
> -    ${python.interpreter} -m nbsphinx
> +    JUPYTER_PATH=${nbconvert}/share/jupyter ${python.interpreter} -m nbsphinx

Apparently not? It seems like an `export XYZ=123` in `checkPhase` doesn't change the environment for `pythonImportsCheckPhase`.
