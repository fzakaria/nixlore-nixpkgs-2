From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:00:31 +0000
Message-ID: <240498.rc1266024432@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266024432
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +    """
> +    return (
> +        entry
> +        for entry in chain(
> +            *(path.rglob("*" + suffix) for suffix in {".so", ".so.*", ".dylib", ".dll"})
> +        )
> +        if entry.is_file()
> +    )

a number of functions in this file seem like they are ripe for abstraction with a function like
```py
def file_paths_matching(regexes):
  return lambda path: (
    entry
    for entry in chain(*(path.rglob(regex) for regex in regexes))
    if entry.is_file()
  )

# then, eg,
get_dynamic_libraries = file_paths_matching({"*.so", "*.so.*", "*.dylib", "*.dll"})
```

* `get_dynamic_libraries`
* `get_static_libraries`
* `get_executables` (with an extra filter)
* `get_cmake_modules`
* `get_headers`
* `get_python_modules`

can then all become one-liners
