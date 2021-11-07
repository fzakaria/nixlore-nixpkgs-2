From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema: 3.2.0 -> 4.2.1
Date: Sun, 07 Nov 2021 16:03:33 +0000
Message-ID: <144982.rc744280179@nixpkgs.nixlore.dev>
In-Reply-To: <144982.patch.58f1c3bd65b1@nixpkgs.nixlore.dev>
References: <144982@nixpkgs.nixlore.dev> <144982.patch.58f1c3bd65b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144982#discussion_r744280179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,28 +1,42 @@
> [...]
> -  checkInputs = [ nose mock pyperf twisted vcversioner ];
> +
> +  propagatedBuildInputs = [
> +    attrs
> +    importlib-metadata
> +    importlib-resources
> +    pyrsistent
> +  ];

The [run-time requirements](https://github.com/Julian/jsonschema/blob/main/setup.cfg#L30-L34) depends on the used Python release.

```suggestion
  propagatedBuildInputs = [
    attrs
    pyrsistent
  ] ++ lib.optionals (pythonOlder "3.8") [
    importlib-metadata
  ] ++ lib.optionals (pythonOlder "3.9") [
    importlib-resources
  ];
```
