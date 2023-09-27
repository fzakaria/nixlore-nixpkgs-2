From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonImportsCheckHook: restrict to propagated build inputs
Date: Wed, 27 Sep 2023 13:39:09 +0000
Message-ID: <257527.rc1338628893@nixpkgs.nixlore.dev>
In-Reply-To: <257527.rc1338377857@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev> <257527.rc1338377857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527#discussion_r1338628893
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
> @@ -1,13 +1,35 @@
> [...]
> +                <(echo "$program_PATH"       | sed -e 's/:/\n/g' | sort --unique) | tail -n+4
> +            diff --unified --color=always \
> +                <(echo "$PYTHONPATH"         | sed -e 's/:/\n/g' | sort --unique)  \
> +                <(echo "$program_PYTHONPATH" | sed -e 's/:/\n/g' | sort --unique) | tail -n+4
> +            true
> +        )
> +        (
> +            buildPythonPath "$out $propagatedBuildInputs $propagatedNativeBuildInputs"

Oh, I should look into that
