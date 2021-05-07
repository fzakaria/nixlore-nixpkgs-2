From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monty: add missing pydanctic and tqdm dependencies
Date: Fri, 07 May 2021 20:10:58 +0000
Message-ID: <122097.rc628482586@nixpkgs.nixlore.dev>
In-Reply-To: <122097.patch.f837f5284a39@nixpkgs.nixlore.dev>
References: <122097@nixpkgs.nixlore.dev> <122097.patch.f837f5284a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122097#discussion_r628482586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -27,14 +29,7 @@ buildPythonPackage rec {
> [...]
> -
> -  # test suite tries to decode bytes, but msgpack now returns a str
> -  # https://github.com/materialsvirtuallab/monty/pull/121
> -  postPatch = ''
> -    substituteInPlace tests/test_serialization.py \
> -      --replace ".decode('utf-8')" ""
> -  '';
> +  propagatedBuildInputs = [ six ruamel_yaml pydantic tqdm ];

```suggestion
  propagatedBuildInputs = [ ruamel_yaml ];
```
