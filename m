From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Tue, 16 May 2023 09:54:20 +0000
Message-ID: <230370.rc1194917261@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1194917261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    autoflake
> +    black
> +    isort
> +    pydantic
> +  ];

This seems to be not quite right. I think you maybe mixed up runtime and build time dependencies or the package is not complete standard. Also we don't want to have any linters in here unless the package imports code from them and not just uses their lints.
