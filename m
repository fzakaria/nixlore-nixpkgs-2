From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-misc: init at 0.1.4
Date: Sun, 12 Sep 2021 22:32:38 +0000
Message-ID: <137464.rc706922242@nixpkgs.nixlore.dev>
In-Reply-To: <137464.patch.60553d262c5a@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev> <137464.patch.60553d262c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464#discussion_r706922242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ cython gfortran numpy ];
> +
> +  # Testing packages that involve cython is a little tricky. We need to point
> +  # pytest to the output directory instead of the source directory. See
> +  #   * https://github.com/NixOS/nixpkgs/pull/137038
> +  #   * https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207
> +  # for more information.
> +  checkInputs = [ pytest-cov pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
