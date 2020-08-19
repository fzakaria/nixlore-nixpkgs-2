From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Upgrade tensorflow (binary) to version 2.2.0
Date: Wed, 19 Aug 2020 08:11:15 +0000
Message-ID: <95736.rc472841527@nixpkgs.nixlore.dev>
In-Reply-To: <95736.patch.5b3cb24d9703@nixpkgs.nixlore.dev>
References: <95736@nixpkgs.nixlore.dev> <95736.patch.5b3cb24d9703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95736#discussion_r472841527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix b/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    python = "py3";
> +    abi = "none";
> +    platform = "any";
> +    sha256 = "0nv855qm2fav70lndsrv810pqgg41sbmd70fk86wk18ih825yxzf";
> +  };
> +
> +  # Tests require too many extra dependencies
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
