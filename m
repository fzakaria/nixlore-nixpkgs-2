From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Fri, 01 Oct 2021 18:47:19 +0000
Message-ID: <130173.rc720469528@nixpkgs.nixlore.dev>
In-Reply-To: <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev> <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#discussion_r720469528
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,18 +1,31 @@
> [...]
>  
> -  propagatedBuildInputs = [ typed-ast psutil mypy-extensions typing-extensions ];
> +  nativeBuildInputs = [
> +    types-toml
> +    types-typed-ast
> +  ];
> +
> +  propagatedBuildInputs = [ typed-ast mypy-extensions typing-extensions toml ];

```suggestion

  postPatch = ''
    echo "python_executable = ${pythonEnv}/bin/python" >> mypy_bootstrap.ini
  '';
  
```
