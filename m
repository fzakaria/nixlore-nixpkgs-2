From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Thu, 11 Feb 2021 01:55:37 +0000
Message-ID: <111079.rc574209668@nixpkgs.nixlore.dev>
In-Reply-To: <111079.rc574128036@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.rc574128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r574209668
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -46,12 +45,14 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>      typing-extensions
>    ];
>  
> -  pytestFlagsArray = [ "--ignore=tests/test_graphql.py" ];
> -
> +  disabledTestFiles = [ "tests/test_graphql.py" ];
> +  # https://github.com/encode/starlette/issues/1131

Nevermind, this breaks fastapi because they *still* haven't gotten rid of UJSONResponse.
