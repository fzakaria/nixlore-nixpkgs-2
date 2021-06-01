From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fastparquet: 0.5.0 -> 0.6.3
Date: Tue, 01 Jun 2021 13:14:27 +0000
Message-ID: <124862.rc643091206@nixpkgs.nixlore.dev>
In-Reply-To: <124862.patch.1fb5018fe9bb@nixpkgs.nixlore.dev>
References: <124862@nixpkgs.nixlore.dev> <124862.patch.1fb5018fe9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124862#discussion_r643091206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -1,23 +1,43 @@
> [...]
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # Workaround https://github.com/NixOS/nixpkgs/issues/123561
> +  preCheck = ''
> +    mv fastparquet/test .
> +    rm -rf fastparquet
> +    fastparquet_test="$out"/${python.sitePackages}/fastparquet/test
> +    ln -s `pwd`/test "$fastparquet_test"

```suggestion
    ln -s $PWD/test "$fastparquet_test"
```
