From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update slither-analyzier & crytic-compiler & echidna
Date: Thu, 20 Jul 2023 18:50:38 +0000
Message-ID: <230067.rc1269845747@nixpkgs.nixlore.dev>
In-Reply-To: <230067.rc1265863219@nixpkgs.nixlore.dev>
References: <230067@nixpkgs.nixlore.dev> <230067.rc1265863219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230067#discussion_r1269845747
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -18,27 +19,31 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    # Test require network access
>    doCheck = false;
>  
> +  # required for import check to work
> +  # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
> +  env.HOME = "/tmp";

see: pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh

```
# Setup hook for checking whether Python imports succeed
echo "Sourcing python-imports-check-hook.sh"

pythonImportsCheckPhase () {
    echo "Executing pythonImportsCheckPhase"

    if [ -n "$pythonImportsCheck" ]; then
        echo "Check whether the following modules can be imported: $pythonImportsCheck"
        export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
        ( cd $out && eval "@pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'" )
    fi
}

if [ -z "${dontUsePythonImportsCheck-}" ]; then
    echo "Using pythonImportsCheckPhase"
    preDistPhases+=" pythonImportsCheckPhase"
fi
```

I honestly don't know how to fix it, and I will let it be for now.
