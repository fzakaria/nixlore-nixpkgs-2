From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 01 Jul 2022 13:58:41 +0000
Message-ID: <179530.rc911989271@nixpkgs.nixlore.dev>
In-Reply-To: <179530.patch.ff12458edcd5@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.patch.ff12458edcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r911989271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheroot/default.nix b/pkgs/development/python-modules/cheroot/default.nix
> @@ -45,13 +45,14 @@ buildPythonPackage rec {
> [...]
>      pypytools
>      pytest-mock
>      pytestCheckHook
>      requests
>      requests-toolbelt
>      requests-unixsocket
> +  ] ++ lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [
> +    pyopenssl

```suggestion
```
might as well drop it entirely otherwise this won't be checked in python updates runs
