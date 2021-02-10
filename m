From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Wed, 10 Feb 2021 22:37:15 +0000
Message-ID: <111079.rc574128036@nixpkgs.nixlore.dev>
In-Reply-To: <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r574128036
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

This issue was closed 10 days ago. Is the test working now? Can we fetch a patch?
