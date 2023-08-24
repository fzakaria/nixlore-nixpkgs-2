From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxlsb: init at 1.0.10
Date: Thu, 24 Aug 2023 01:28:57 +0000
Message-ID: <247906.rc1303690077@nixpkgs.nixlore.dev>
In-Reply-To: <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
References: <247906@nixpkgs.nixlore.dev> <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247906#discussion_r1303690077
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxlsb/default.nix b/pkgs/development/python-modules/pyxlsb/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "pyxlsb";
> +  version = "1.0.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-gGLR6oYm0/GYDosc/pGkSDdHRJJC7LYQE7wt+FQ19oU=";
> +  };
> +

Can we add:

```
# package has no tests
doCheck = false;
```

explicitly? `doCheck` is true by default, and `setuptoolsCheckPhase` will run. It won't do anything, but IMO we might as well skip it and document what's going on at the same time.
