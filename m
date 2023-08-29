From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Tue, 29 Aug 2023 05:49:52 +0000
Message-ID: <251923.rc1308243961@nixpkgs.nixlore.dev>
In-Reply-To: <251923.rc1308152134@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.rc1308152134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1308243961
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -101,19 +101,40 @@ in buildPythonPackage rec {
> [...]
>    checkPhase = ''
>      runHook preCheck
>      pushd "$out"
> -    ${python.interpreter} -c 'import numpy, sys; sys.exit(numpy.test("fast", verbose=10) is False)'
> +    pytestCheckPhase
>      popd
>      runHook postCheck
>    '';

Disabling test using the first option would be uglier, `pytestCheckHook` is a better option.

> do we want to run their full test suite or stick to running their fast test suite?

Fast one would likely lead to less breakages which imo is preferred. I'll try to replicate it
