From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Fri, 01 Oct 2021 18:53:22 +0000
Message-ID: <130173.rc720472858@nixpkgs.nixlore.dev>
In-Reply-To: <130173.rc720469528@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev> <130173.rc720469528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#discussion_r720472858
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

> If you have installed typed packages in another Python installation or environment, mypy won’t automatically find them. One option is to install another copy of those packages in the environment in which you use to run mypy. Alternatively, you can use the --python-executable flag to point to the target Python executable, and mypy will find packages installed for that Python executable.

https://github.com/python/mypy/blob/v0.910/docs/source/installed_packages.rst#using-installed-packages-with-mypy-pep-561
