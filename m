From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:12:17 +0000
Message-ID: <240498.rc1266033984@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266033984
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +    if (_lib_dir := store_path / "lib").exists():
> +        logging.debug("Found lib directory, checking for libraries.")
> +        _has_dynamic_libraries = has_dynamic_libraries(_lib_dir)
> +        logging.debug(f"Found dynamic libraries: {_has_dynamic_libraries}")
> +        features.has_lib |= _has_dynamic_libraries
> +        _has_static_libraries = has_static_libraries(_lib_dir)
> +        logging.debug(f"Found static libraries: {_has_static_libraries}")
> +        features.has_static |= _has_static_libraries

```suggestion
        logging.debug("Found lib directory, checking for libraries.")
        features.has_lib |= has_dynamic_libraries(_lib_dir)
        features.has_static |= has_static_libraries(_lib_dir)
```
