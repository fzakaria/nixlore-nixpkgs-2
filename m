From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytestCheckHook: Add disabledTestFiles option
Date: Sun, 24 Jan 2021 15:06:42 +0000
Message-ID: <108529.rc563305697@nixpkgs.nixlore.dev>
In-Reply-To: <108529.patch.a3434b5da909@nixpkgs.nixlore.dev>
References: <108529@nixpkgs.nixlore.dev> <108529.patch.a3434b5da909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108529#discussion_r563305697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -36,6 +37,13 @@ function pytestCheckPhase() {
> [...]
>        args+=" -k \""$disabledTestsString"\""
>      fi
> +    for file in "${disabledTestFiles[@]}"; do
> +      if [ ! -f "$file" ]; then
> +        echo "Disabled test file \"$file\" does not exist. Aborting"
> +        exit 1
> +      fi
> +      args+=" --ignore=$file"

This seems problematic if the filename contains whitespace.
