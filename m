From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 26 Oct 2021 15:38:10 +0000
Message-ID: <142860.rc736676329@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736609888@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736609888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r736676329
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -405,9 +405,13 @@ in with passthru; stdenv.mkDerivation {
>      # Get rid of retained dependencies on -dev packages, and remove
>      # some $TMPDIR references to improve binary reproducibility.
>      # Note that the .pyc file of _sysconfigdata.py should be regenerated!
> +    shopt -u failglob
> +    shopt -s nullglob

I tried and unfortunately it doesn't.
`line 1: shopt: -s: invalid shell option name`
