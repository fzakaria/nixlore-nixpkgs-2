From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] volatility: 2.6.1 -> unstable-2020-12-12, fix the build
Date: Sun, 07 Aug 2022 14:45:53 +0000
Message-ID: <184782.rc939679174@nixpkgs.nixlore.dev>
In-Reply-To: <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev> <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782#discussion_r939679174
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/openpyxl/default.nix b/pkgs/development/python2-modules/openpyxl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # LICENSE.rst is missing, and setup.cfg currently doesn't contain anything useful anyway
> +    # This should likely be removed in the next update
> +    rm setup.cfg
> +  '';
> +
> +  # Tests are not included in archive.
> +  # https://bitbucket.org/openpyxl/openpyxl/issues/610
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "openpyxl" ];
```
