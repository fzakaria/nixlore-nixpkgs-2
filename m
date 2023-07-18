From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:08:56 +0000
Message-ID: <240498.rc1266031135@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266031135
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +        store_path / "lib" / "pkgconfig",
> +        store_path / "share" / "pkgconfig",
> +        store_path / "lib" / "cmake",
> +        store_path / "share" / "aclocal",
> +    ]:
> +        if dir.exists():
> +            logging.debug(f"Found dev directory: {dir}")
> +            features.has_dev = True

```suggestion
    features.has_dev = any(dir.exists() for dir in [
        store_path / "include",
        store_path / "lib" / "pkgconfig",
        store_path / "share" / "pkgconfig",
        store_path / "lib" / "cmake",
        store_path / "share" / "aclocal",
    ])
```
