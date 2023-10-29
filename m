From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:56:48 +0000
Message-ID: <122608.rc1375341128@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375341128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/helpers.nix b/pkgs/build-support/flatten-references-graph/helpers.nix
> @@ -0,0 +1,37 @@
> [...]
> +      set -- discover -p '*_test.py'
> +    fi
> +
> +    ${pythonPackages.python}/bin/python -m unittest "''${@}"
> +  '';
> +
> +  format = writeCheckedBashBin "format" ''
> +    ${pythonPackages.autopep8}/bin/autopep8 -r -i . "''${@}"

```suggestion
    ${python3Packages.flake8}/bin/flake8 --show-source ''${@}
  '';

  unittest = writeCheckedBashBin "unittest" ''
    if [ "$#" -eq 0 ]; then
      set -- discover -p '*_test.py'
    fi

    ${python3Packages.python}/bin/python -m unittest "''${@}"
  '';

  format = writeCheckedBashBin "format" ''
    ${python3Packages.autopep8}/bin/autopep8 -r -i . "''${@}"
```
