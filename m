From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 13:10:56 +0000
Message-ID: <96456.rc478407028@nixpkgs.nixlore.dev>
In-Reply-To: <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r478407028
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -23,14 +23,19 @@ buildPythonPackage rec {
> [...]
> +      --deselect tests/test_black.py::PrimerCLITests::test_async_main \
> +      --deselect tests/test_primer.py::PrimerLibTests::test_gen_check_output \
> +      --deselect tests/test_primer.py::PrimerLibTests::test_process_queue \
> +      --deselect tests/test_primer.py::PrimerCLITests::test_async_main
>    '';
>  
> -  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast ];
> +  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast mypy-extensions typing-extensions ];

These should be broken onto separate lines and sorted alphabetically.

```suggestion
  propagatedBuildInputs = [ 
    appdirs
    attrs 
    ...
  ];
```
