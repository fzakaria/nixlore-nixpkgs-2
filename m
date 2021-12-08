From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 23:54:12 +0000
Message-ID: <149731.rc765332103@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765332103
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +                    missingDeps[path] = missing
> +        except ELFError:
> +            pass
> +
> +    # Print a summary of the missing dependencies at the end
> +    for path, deps in missingDeps.items():
> +        for dep in deps:
> +            print("autoPatchelfHook could not satisfy dependency {} wanted by {}".format(dep, path))

```suggestion
            print(f"autoPatchelfHook could not satisfy dependency {dep} wanted by {path}")
```
