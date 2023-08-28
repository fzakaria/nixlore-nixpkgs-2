From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Mon, 28 Aug 2023 11:43:57 +0000
Message-ID: <251923.rc1307318003@nixpkgs.nixlore.dev>
In-Reply-To: <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1307318003
X-GitHub-Login: SuperSandro2000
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

Please use pytestCheckHook
