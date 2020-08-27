From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 12:25:30 +0000
Message-ID: <96456.rc478378897@nixpkgs.nixlore.dev>
In-Reply-To: <96456.rc478372973@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.rc478372973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r478378897
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -23,14 +23,19 @@ buildPythonPackage rec {
> [...]
>    # Don't know why these tests fails
>    # Disable test_expression_diff, because it fails on darwin
> +  # Disable Primer* tests because they depend on black beeing in PATH
>    checkPhase = ''
>      LC_ALL="en_US.UTF-8" pytest \
>        --deselect tests/test_black.py::BlackTestCase::test_expression_diff \
>        --deselect tests/test_black.py::BlackTestCase::test_cache_multiple_files \
>        --deselect tests/test_black.py::BlackTestCase::test_failed_formatting_does_not_get_cached

Done. Thank you!
