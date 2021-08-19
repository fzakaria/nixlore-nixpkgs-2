From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyglet: 1.4.2 -> 1.5.19
Date: Thu, 19 Aug 2021 21:58:35 +0000
Message-ID: <134735.rc692514440@nixpkgs.nixlore.dev>
In-Reply-To: <134735.rc692312380@nixpkgs.nixlore.dev>
References: <134735@nixpkgs.nixlore.dev> <134735.rc692312380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134735#discussion_r692514440
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -55,26 +62,39 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [
>      pytest
>    ];
>  
> +  # test list taken from .travis.yml
>    checkPhase = ''
> -    py.test tests/unit tests/integration
> +    PYGLET_HEADLESS=True pytest --ignore=tests/base --ignore=tests/interactive --ignore=tests/integration --ignore=tests/unit/text/test_layout.py

Figured this out, thanks for the suggestion.
