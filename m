From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pmdarima: init at 2.0.3
Date: Sun, 17 Sep 2023 16:42:37 +0000
Message-ID: <255700.rc1328115988@nixpkgs.nixlore.dev>
In-Reply-To: <255700.patch.c94459586a92@nixpkgs.nixlore.dev>
References: <255700@nixpkgs.nixlore.dev> <255700.patch.c94459586a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255700#discussion_r1328115988
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cd $out/lib/${python.libPrefix}/site-packages
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [
> +    # toches internet
> +    "--deselect=pmdarima/datasets/tests/test_load_datasets.py::test_load_from_web"
> +  ];

`disabledTests` and `disabledTestPaths` are helpers to disable tests.

```suggestion
  disabledTests= [
    # touches internet
    "test_load_from_web"
  ];
```
