From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:56:56 +0000
Message-ID: <154764.rc783932407@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783932407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    cp pip-build/dist/*.whl dist/
> +  '';
> +
> +  installPhase = ''
> +    ${python3}/bin/python -m pip install dist/*.whl --prefix $out
> +  '';
> +
> +  nativeBuildInputs = [ python3Packages.cython python3Packages.pip ];

```suggestion
  nativeBuildInputs = [ python3.pkgs.cython python3.pkgs.pip ];
```
We want to make sure that we are always using the same python.
