From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 23:32:30 +0000
Message-ID: <149731.rc765323533@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765323533
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +def autoPatchelf(pathsToPatch, libDirs, runtimeDeps, recurse = True, ignoreMissing = False):
> +    if not pathsToPatch:
> +        sys.exit("no paths to patch, stopping.")
> +
> +    # Add all shared objects of the current output path to the cache,
> +    # before libDirs, so that they are chosen first in findDependency.
> +    populateCache(pathsToPatch, recurse);
> +    populateCache(libDirs);

```suggestion
    populateCache(pathsToPatch, recurse)
    populateCache(libDirs)
```
