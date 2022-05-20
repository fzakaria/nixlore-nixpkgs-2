From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.requirements-detector: 0.7 -> 1.0.3
Date: Fri, 20 May 2022 21:40:25 +0000
Message-ID: <173807.rc878560443@nixpkgs.nixlore.dev>
In-Reply-To: <173807.patch.9d1932e38b40@nixpkgs.nixlore.dev>
References: <173807@nixpkgs.nixlore.dev> <173807.patch.9d1932e38b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173807#discussion_r878560443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
> @@ -60,6 +54,17 @@ buildPythonApplication rec {
> [...]
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'requirements-detector = "^0.7"' 'requirements-detector = "*"' \
> +      --replace 'pep8-naming = ">=0.3.3,<=0.10.0"' 'pep8-naming = "*"' \
> +      --replace 'mccabe = "^0.6.0"' 'mccabe = "*"'
> +  '';

I think it makes more sense to keep this close to `src`.
