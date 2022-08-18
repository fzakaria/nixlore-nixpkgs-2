From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydmd: fixed missing dependency
Date: Thu, 18 Aug 2022 15:26:58 +0000
Message-ID: <187290.rc949294330@nixpkgs.nixlore.dev>
In-Reply-To: <187290.patch.fe4c35b4c2f2@nixpkgs.nixlore.dev>
References: <187290@nixpkgs.nixlore.dev> <187290.patch.fe4c35b4c2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187290#discussion_r949294330
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezyrb/default.nix b/pkgs/development/python-modules/ezyrb/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pythonImportsCheck = [
> +    "ezyrb"
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Exclude long tests
> +    "--ignore=tests/test_podae.py"
> +  ];

```suggestion
  disabledTestPaths = [
    # Exclude long tests
    "tests/test_podae.py"
  ];
```
