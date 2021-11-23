From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops: fix dependencies
Date: Tue, 23 Nov 2021 00:53:25 +0000
Message-ID: <147049.rc754738883@nixpkgs.nixlore.dev>
In-Reply-To: <147049.patch.192bbb938c50@nixpkgs.nixlore.dev>
References: <147049@nixpkgs.nixlore.dev> <147049.patch.192bbb938c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147049#discussion_r754738883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/construct/2.10.54.nix b/pkgs/development/python-modules/construct/2.10.54.nix
> @@ -14,9 +14,20 @@ buildPythonPackage rec {
> [...]
> +    "tests/test_compiler.py"
> +  ];
> +
> +  disabledTests = [
> +    "test_timestamp"
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    "test_multiprocessing"
> +  ]);

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    "test_multiprocessing"
  ];
```
nit: Those are optional.
