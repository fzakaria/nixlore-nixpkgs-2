From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Wed, 05 Jul 2023 14:20:48 +0000
Message-ID: <241698.rc1253185967@nixpkgs.nixlore.dev>
In-Reply-To: <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev> <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1253185967
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -70,6 +97,14 @@ buildPythonApplication rec {
> [...]
>        --subst-var-by nodeenv ${nodeenv}
> +    substituteInPlace pre_commit/clientlib.py \
> +      --subst-var-by nodeenv ${nodeenv}
> +
> +    # meta-hook-rewiring needs a git repo, not just a source dir
> +    # let it have one in the nix store
> +    echo SRC ${src}
> +    substituteInPlace pre_commit/clientlib.py \

This substitution is supposed to populate the REPO_ROOT variable, but as far as I can tell it doesn't work either
