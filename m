From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 23:25:57 +0000
Message-ID: <149731.rc765320723@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765320723
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +        return True
> +
> +    # Otherwise, we simply return whether the ABIs are identical.
> +    return wanted == got
> +
> +
> +cachedPaths = set()
> +sonameCache = defaultdict(list) # (soname, arch) -> [ (libdir, osabi) ]

```suggestion
sonameCache: defaultdict[Tuple[str, str], Tuple[Path, str]] = defaultdict(list)
```
