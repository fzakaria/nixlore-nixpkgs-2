From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sat, 25 Dec 2021 00:25:59 +0000
Message-ID: <149731.rc775092200@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775092200
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,332 @@
> [...]
> +
> +    # Print a summary of the missing dependencies at the end
> +    for dep in dependencies:
> +        if not dep.found:
> +            print(f"auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
> +
> +    any_missing = any(not dep.found for dep in dependencies)
> +    if any_missing and not ignoreMissing:

```suggestion
    missing = [dep for dep in dependencies if not dep.found]
    
    # Print a summary of the missing dependencies at the end
    for dep in missing:
        print(f"auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")

    if missing and not ignore_missing:
```
