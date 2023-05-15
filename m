From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: build offline documentation in separate derivation
Date: Mon, 15 May 2023 15:25:26 +0000
Message-ID: <229569.rc1194003031@nixpkgs.nixlore.dev>
In-Reply-To: <229569.patch.39b095c6a19d@nixpkgs.nixlore.dev>
References: <229569@nixpkgs.nixlore.dev> <229569.patch.39b095c6a19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229569#discussion_r1194003031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -54,16 +58,34 @@ buildPythonPackage rec {
> [...]
> +      ];
> +
> +      inherit (python) pythonVersion;
> +      inherit meta;
> +    };
>    };
> +
> +  inherit meta;

I would rather keep meta here where people expect it and rely on the rec to get it into passthru. We could do that with the other variables, too, to clean out the let in.
