From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxtest: build using python3
Date: Thu, 29 Apr 2021 23:52:47 +0000
Message-ID: <121179.rc623498248@nixpkgs.nixlore.dev>
In-Reply-To: <121179.patch.7c938486c874@nixpkgs.nixlore.dev>
References: <121179@nixpkgs.nixlore.dev> <121179.patch.7c938486c874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121179#discussion_r623498248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxtest/default.nix b/pkgs/development/libraries/cxxtest/default.nix
> @@ -13,13 +13,22 @@ buildPythonApplication rec {
> [...]
> +    ply
> +  ];
> +
>    postCheck = ''
> -    python scripts/cxxtestgen --error-printer -o build/GoodSuite.cpp ../test/GoodSuite.h
> -    $CXX -I.. -o build/GoodSuite build/GoodSuite.cpp
> -    build/GoodSuite
> +    python scripts/cxxtestgen --error-printer -o python3/build/GoodSuite.cpp ../test/GoodSuite.h

```suggestion
    ${python.interpreter} scripts/cxxtestgen --error-printer -o python3/build/GoodSuite.cpp ../test/GoodSuite.h
```
