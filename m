From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 13:17:31 +0000
Message-ID: <96456.rc478411373@nixpkgs.nixlore.dev>
In-Reply-To: <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r478411373
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -23,14 +23,19 @@ buildPythonPackage rec {
> [...]
> +      --deselect tests/test_primer.py::PrimerCLITests::test_async_main
>    '';
>  
> -  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast ];
> +  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast mypy-extensions typing-extensions ];
>  
>    meta = with stdenv.lib; {
>      description = "The uncompromising Python code formatter";

Add changelog below homepage:
```suggestion
    description = "The uncompromising Python code formatter";
    changelog = "https://black.readthedocs.io/en/stable/change_log.html";
```

or one of following:
```
changelog = "https://github.com/psf/black/blob/${version}/CHANGES.md";
changelog = "https://github.com/psf/black/releases/tag/${version}";
```
