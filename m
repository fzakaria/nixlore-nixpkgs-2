From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.pika: add missing test input gevent
Date: Wed, 12 May 2021 22:32:22 +0000
Message-ID: <122170.rc631443062@nixpkgs.nixlore.dev>
In-Reply-To: <122170.rc628733825@nixpkgs.nixlore.dev>
References: <122170@nixpkgs.nixlore.dev> <122170.rc628733825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122170#discussion_r631443062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
> @@ -16,7 +17,7 @@ buildPythonPackage rec {
>      sha256 = "f023d6ac581086b124190cb3dc81dd581a149d216fa4540ac34f9be1e3970b89";
>    };
>  
> -  checkInputs = [ nose mock twisted tornado ];
> +  checkInputs = [ gevent nose mock twisted tornado ];

I patched `setup.cfg` to remove `stop = 1` (which makes nose stop at the first failure) to discover which test it is. Turns out it's most (all?) of them in `tests/acceptance`. Thus let's patch `setup.cfg` in the following way:
```nix
  postPatch = ''
    # don't stop at first test failure
    # don't run acceptance tests because they access the network
    # don't report test coverage
    substituteInPlace setup.cfg \
      --replace "stop = 1" "stop = 0" \
      --replace "tests=tests/unit,tests/acceptance" "tests=tests/unit"
      --replace "with-coverage = 1" "with-coverage = 0" \
  '';
```

And finally please do
```nix
  checkPhase = ''
    runHook preCheck

    PIKA_TEST_TLS=true nosetests

    runHook postCheck
  '';
```
