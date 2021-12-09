From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 00:19:40 +0000
Message-ID: <149731.rc765341683@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765341683
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    # Add all shared objects of the current output path to the cache,
> +    # before libDirs, so that they are chosen first in findDependency.
> +    populateCache(pathsToPatch, recurse);
> +    populateCache(libDirs);
> +
> +    missingDeps = {}
> +    failed = False
> +    for path in walk(pathsToPatch, recurse):

```suggestion
    for path in chain.from_iterable(p.rglob('*') if recurse else p.glob('*')
                                    for p in pathsToPatch):
        if path.is_dir():
            continue
```

With that you should be able to drop the `walk` function above.
