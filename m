From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Fri, 10 Dec 2021 05:23:02 +0000
Message-ID: <149731.rc766345858@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765358699@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765358699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r766345858
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +            continue
> +
> +        if foundDependency := findDependency(dep, fileArch, fileOsabi):
> +            rpath.append(foundDependency)
> +            print("    {} -> found: {}".format(dep, foundDependency))
> +        else:
> +            print("    {} -> not found!".format(dep))
> +            yield dep

I'd probably return a list of [`dataclasses`](https://docs.python.org/3/library/dataclasses.html) or [`namedtuples`](https://docs.python.org/3/library/collections.html#collections.namedtuple), eg. like this:

```python
@dataclass
class Dependency:
    path: Path
    found: bool = False

def auto_patchelf_file(path: Path, deps: List[Dependency]) -> List[Dependency]:
    ...
```
