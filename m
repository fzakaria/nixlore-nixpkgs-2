From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Tue, 09 Jul 2024 12:15:06 +0000
Message-ID: <255937.rc1670422593@nixpkgs.nixlore.dev>
In-Reply-To: <255937.rc1668882447@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.rc1668882447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1670422593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = tag;
> +    hash = "sha256-nULngwBG/ebICRDi6HMHBdT+r/oq6tbDL7C1iMZpMsA=";
> +  };
> +in
> +buildPythonPackage {
> +  pname = "fluent-syntax";
> +  inherit version;
> +  format = "setuptools";

That is not necessary, the builder will fallback to setuptools and we want to use pyproject = true in the future for all packages possible. Please see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#:~:text=in%20wrapped%20programs.-,pyproject,-%3A%20Whether%20the%20pyproject
