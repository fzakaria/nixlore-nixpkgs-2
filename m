From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 06:44:40 +0000
Message-ID: <138080.rc713636648@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713636648
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +      sha256 = "17hcgb7r7cy8r1pwbdh8di0nvykdswlqj73c85k6z8m0filj3hbh";
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  oildev = python27Packages.buildPythonPackage rec {

I would add a comment similar to what you wrote in `nix-py-dev-oil`. Something like
```
# Oil is not meant to be used as a library at the moment, and upstream has expressed no interest in doing so.
# this derivation is meant to add the patches required to do so without disturbing upstream too much.
```

(coming to this I was wondering why this was needed, this is just an attempt at providing a short answer)
