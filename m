From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Fri, 12 Jun 2020 23:41:04 +0000
Message-ID: <90208.rc439681031@nixpkgs.nixlore.dev>
In-Reply-To: <90208.patch.818cf7827bd5@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev> <90208.patch.818cf7827bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#discussion_r439681031
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
> @@ -0,0 +1,27 @@
> [...]
> +    done
> +
> +    # Python 2
> +    for pyc in $(find "$out" -name "*.pyc"); do
> +        rm -rf "$pyc"
> +    done
> +
> +    find "$out"/@pythonSitePackages@ -name "*.py" -print | xargs @pythonInterpreter@ -OO -m compileall -q -f -i -

should only run when python scripts are actually located in build output
```suggestion
    find "$out"/@pythonSitePackages@ -name "*.py" -exec @pythonInterpreter@ -OO -m compileall -q -f -j $NIX_BUILD_CORES {} +
```
