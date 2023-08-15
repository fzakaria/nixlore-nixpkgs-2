From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Tue, 15 Aug 2023 07:21:38 +0000
Message-ID: <241698.rc1294271616@nixpkgs.nixlore.dev>
In-Reply-To: <241698.rc1253185967@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev> <241698.rc1253185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1294271616
X-GitHub-Login: anund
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

Superficially it looks like you're missing surrounding @'s in the patch. See https://nixos.org/manual/nixpkgs/stable/#fun-substitute.
