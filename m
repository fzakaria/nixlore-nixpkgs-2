From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 3.2.0 -> 4.1.0; pythonPackages.versioningit: init at 1.1.1
Date: Mon, 02 May 2022 19:31:27 +0000
Message-ID: <171179.rc863124328@nixpkgs.nixlore.dev>
In-Reply-To: <171179.patch.049d2527c414@nixpkgs.nixlore.dev>
References: <171179@nixpkgs.nixlore.dev> <171179.patch.049d2527c414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171179#discussion_r863124328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    packaging
> +    setuptools
> +    tomli
> +  ];

```suggestion
  propagatedBuildInputs = [
    packaging
    setuptools
    tomli
  ] ++ lib.optionals (pythonOlder "3.10") [
    importlib-metadata
  ];
```
`dataclasses` is mentioned for Python < 3.7. I suggest to use `disabled = pythonOlder "3.7";` as everything else is EOL.

Could you please check if we can use `pytestCheckHook` to run the tests?
