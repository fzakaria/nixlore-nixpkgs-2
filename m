From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: do not propagate flake8
Date: Sat, 23 Jan 2021 16:21:05 +0000
Message-ID: <109501.rc563170639@nixpkgs.nixlore.dev>
In-Reply-To: <109501.patch.24a4bbf2ead1@nixpkgs.nixlore.dev>
References: <109501@nixpkgs.nixlore.dev> <109501.patch.24a4bbf2ead1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109501#discussion_r563170639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
> @@ -30,17 +30,20 @@ buildPythonPackage rec {
> [...]
> -    ++ stdenv.lib.optional (withProvider "pyflakes") pyflakes
> -    ++ stdenv.lib.optional (withProvider "pylint") pylint
> -    ++ stdenv.lib.optional (withProvider "rope") rope
> -    ++ stdenv.lib.optional (withProvider "yapf") yapf
> -    ++ stdenv.lib.optional isPy27 configparser
> -    ++ stdenv.lib.optionals (pythonOlder "3.2") [ backports_functools_lru_cache futures ];
> +  # Do not propagate flake8 or it will enable pyflakes implicitly
> +  buildInputs = [ flake8 ];

This was needed for tests no? I think it should be in `checkInputs` than.
