From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Mon, 28 Aug 2023 12:13:10 +0000
Message-ID: <251923.rc1307345502@nixpkgs.nixlore.dev>
In-Reply-To: <251923.rc1307318003@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.rc1307318003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1307345502
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -106,10 +106,31 @@ in buildPythonPackage rec {
> [...]
> +    ] ++ lib.optionals stdenv.isAarch64 [
> +      "test_big_arrays" # OOM on a 16G machine
> +    ];
> +  in ''
>      runHook preCheck
>      pushd "$out"
> -    ${python.interpreter} -c 'import numpy, sys; sys.exit(numpy.test("fast", verbose=10) is False)'
> +    pytest -v ${lib.optionalString (disabledTests != [ ]) "-k ${lib.escapeShellArg (lib.concatMapStringsSep " and " (t: "not ${t}") disabledTests)}"}

Done
