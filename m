From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 20 May 2021 12:10:01 +0000
Message-ID: <120479.rc636041526@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r636041526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postPatch =''
> +    substituteInPlace tests/test_earcut.py --replace \
> +    "pytest.raises(ValueError, message=\"Expecting ValueError\")" \
> +    "pytest.raises(ValueError)"
> +  '';
> +
> +  buildInputs = [ pybind11 ];

```suggestion
  nativeBuildInputs = [ pybind11 ];
```
