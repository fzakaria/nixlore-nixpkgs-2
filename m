From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.pycharm: add cython debug speedups
Date: Fri, 15 Jul 2022 14:01:52 +0000
Message-ID: <181600.rc922196833@nixpkgs.nixlore.dev>
In-Reply-To: <181600.patch.45c36fbb01cd@nixpkgs.nixlore.dev>
References: <181600@nixpkgs.nixlore.dev> <181600.patch.45c36fbb01cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181600#discussion_r922196833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -189,6 +189,18 @@ let
> [...]
> +      postInstall = ''
> +      echo "compiling cython debug speedups"
> +      if [ -d plugins/python-ce ]
> +      then
> +          python3 plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
> +      else
> +          python3 plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
> +      fi

```suggestion
      if [[ -d plugins/python-ce ]]; then
          ${python.interpreter} plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
      else
          ${python.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
      fi
```
