From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: Add to pythonPackages
Date: Mon, 06 Jun 2022 19:16:10 +0000
Message-ID: <175770.rc890466647@nixpkgs.nixlore.dev>
In-Reply-To: <175770.patch.36431ec1c5df@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev> <175770.patch.36431ec1c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770#discussion_r890466647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    vapoursynth
> +  ];
> +
> +  checkPhase = ''
> +    python -m unittest discover -s $src/test -p "*test.py"

```suggestion
    ${python.interpreter} -m unittest discover -s $src/test -p "*test.py"
```
