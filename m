From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:10:54 +0000
Message-ID: <240498.rc1266032869@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266032869
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +        store_path / "share" / "doc",
> +        store_path / "share" / "gtk-doc",
> +        store_path / "share" / "devhelp" / "books",
> +        store_path / "share" / "man",
> +    ]:
> +        if dir.exists():
> +            logging.debug(f"Found doc directory: {dir}")
> +            features.has_doc = True

```suggestion
    features.has_doc = any(dir.exists() for dir in [
         store_path / "share" / "info",
         store_path / "share" / "doc",
         store_path / "share" / "gtk-doc",
         store_path / "share" / "devhelp" / "books",
         store_path / "share" / "man",
     ])
```
