From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:24:02 +0000
Message-ID: <243459.rc1264022999@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.91a6e509ff5d@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.91a6e509ff5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264022999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-radix-sr/default.nix b/pkgs/development/python-modules/py-radix-sr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-4MD5IjgIVrvfeFxwH2dmHxtcXLZ3kwhTLOPCemIEzX0=";
> +  };
> +
> +  pythonImportsCheck = [
> +    "radix"
> +  ];
> +
> +  nativeCheckInputs = [ coverage nose ];

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
We're not interested in coverage and need something that actually runs the tests.
