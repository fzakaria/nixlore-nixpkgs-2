From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cairosvg: 2.5.1 -> 2.5.2; pythonPackages.celery: add missing requirement; cleanups, format,
Date: Mon, 08 Mar 2021 07:56:23 +0000
Message-ID: <115361.rc589228411@nixpkgs.nixlore.dev>
In-Reply-To: <115361.patch.089b96e21799@nixpkgs.nixlore.dev>
References: <115361@nixpkgs.nixlore.dev> <115361.patch.089b96e21799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115361#discussion_r589228411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
> @@ -23,17 +23,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    checkInputs = with python3.pkgs; [
> -    nose pytestCheckHook
> +    nose
> +    pytestCheckHook
>    ];
>  
> +  pythonImportsCheck = [ "csvkit" ];

It feels weird to use `pythonImportsCheck` for an application.
