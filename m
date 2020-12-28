From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Mon, 28 Dec 2020 20:12:23 +0000
Message-ID: <103412.rc549473481@nixpkgs.nixlore.dev>
In-Reply-To: <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r549473481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "cython>=0.21" "cython" \
> +      --replace "numpy>=1.12" "numpy" \
> +      --replace "scipy>=1.0" "scipy"
> +  '';
> +

```suggestion

  nativeBuildInputs = [ setuptoolsBuildHook ];

  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ openmp ];

```
