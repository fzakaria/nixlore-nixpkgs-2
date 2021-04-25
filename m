From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: 1.8.1 -> 1.9.0
Date: Sun, 25 Apr 2021 22:26:34 +0000
Message-ID: <120444.rc619888577@nixpkgs.nixlore.dev>
In-Reply-To: <120444.rc619761803@nixpkgs.nixlore.dev>
References: <120444@nixpkgs.nixlore.dev> <120444.rc619761803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120444#discussion_r619888577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -36,11 +33,11 @@ buildPythonPackage rec {
> [...]
>      six
>      typing-extensions
> -  ] ++ lib.optional (pythonOlder "3.5") [ typing ];
> +  ];
>  
>    checkInputs = [
> +    pytestCheckHook
>      pytestrunner

It's unnecessary and, if I remember correctly, has caused problems in the past. It's also counterinuitive to have `pytestrunner` as an input even though we run the tests in a different way.
