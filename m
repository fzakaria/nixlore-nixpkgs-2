From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Tue, 29 Aug 2023 03:22:57 +0000
Message-ID: <251923.rc1308152134@nixpkgs.nixlore.dev>
In-Reply-To: <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1308152134
X-GitHub-Login: tjni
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

Perhaps checking out what they do in their [custom test runner](https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L79) in terms of adding arguments to pytest could help.

1. If we use their existing test runner, it looks like we can pass custom pytest args using the `extra_argv` param.
2. If we switch to pytestCheckHook, do we want to run their full test suite or stick to running their fast test suite?
