From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: 1.8.1 -> 1.9.0
Date: Sun, 25 Apr 2021 06:50:30 +0000
Message-ID: <120444.rc619761803@nixpkgs.nixlore.dev>
In-Reply-To: <120444.patch.ce4ebc5bc88c@nixpkgs.nixlore.dev>
References: <120444@nixpkgs.nixlore.dev> <120444.patch.ce4ebc5bc88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120444#discussion_r619761803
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

`pytestrunner` should be in `nativeBuildInputs` because it's required even if `doCheck = false`. Even better would be to patch the dependency out.
