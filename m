From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 04:37:45 +0000
Message-ID: <107845.rc550730027@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550730027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    pythonMajorMinor = "${python.sourceVersion.major}.${python.sourceVersion.minor}";
> +    src = "${openbabel}/lib/python${pythonMajorMinor}/site-packages";
> +    # these env variables are used by the bindings to find libraries
> +    # they need to be included explicitly in your nix-shell for
> +    # some functionality to work (inparticular, pybel).
> +    # see https://openbabel.org/docs/dev/Installation/install.html
> +    BABEL_LIBDIR = "${openbabel}/openbabel/3.1.0";
> +    LD_LIBRARY_PATH = openbabel;

```suggestion
    version = "3.1.1";
    
    src = "${openbabel}/lib/python"${python.sourceVersion.major}.${python.sourceVersion.minor}"/site-packages";
    
    nativeBuildInputs = [ openbabel ];
    
    # these env variables are used by the bindings to find libraries
    # they need to be included explicitly in your nix-shell for
    # some functionality to work (inparticular, pybel).
    # see https://openbabel.org/docs/dev/Installation/install.html
    BABEL_LIBDIR = "${openbabel}/openbabel/3.1.0";
    LD_LIBRARY_PATH = openbabel;
```

This is overwriting the LD_LIBRARY_PATH which is not ideal. Please append it instead.
