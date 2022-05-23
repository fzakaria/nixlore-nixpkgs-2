From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.requirements-detector: 0.7 -> 1.0.3
Date: Mon, 23 May 2022 22:01:00 +0000
Message-ID: <173807.rc879898876@nixpkgs.nixlore.dev>
In-Reply-To: <173807.rc878560443@nixpkgs.nixlore.dev>
References: <173807@nixpkgs.nixlore.dev> <173807.rc878560443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173807#discussion_r879898876
X-GitHub-Login: fabaff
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

I'm trying follow more or less `nixpkgs-hammering`'s style recommendation on the ordering.
