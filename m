From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-lsp-server: make some dependencies optional
Date: Sun, 22 Aug 2021 18:09:26 +0000
Message-ID: <135276.rc693537133@nixpkgs.nixlore.dev>
In-Reply-To: <135276.patch.3e3938a6650e@nixpkgs.nixlore.dev>
References: <135276@nixpkgs.nixlore.dev> <135276.patch.3e3938a6650e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135276#discussion_r693537133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -62,6 +70,21 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests =
> +    lib.optional (!withPycodestyle) "test_workspace_loads_pycodestyle_config";
> +
> +  disabledTestPaths =
> +    lib.optional (!withAutopep8) "test/plugins/test_autopep8_format.py"

```suggestion
  disabledTests = lib.optional (!withPycodestyle) "test_workspace_loads_pycodestyle_config";

  disabledTestPaths = lib.optional (!withAutopep8) "test/plugins/test_autopep8_format.py"
```
