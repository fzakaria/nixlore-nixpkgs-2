From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: fix cross compilation, cleanup checkPhase
Date: Sun, 14 Aug 2022 16:18:51 +0000
Message-ID: <186559.rc945312275@nixpkgs.nixlore.dev>
In-Reply-To: <186559.patch.3c9db360007a@nixpkgs.nixlore.dev>
References: <186559@nixpkgs.nixlore.dev> <186559.patch.3c9db360007a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186559#discussion_r945312275
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -35,26 +36,16 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    ctest -E '.*valgrind.*'
> -
> -    runHook postCheck
> -  '';
> -
>    doCheck = !stdenv.hostPlatform.isStatic;
> +  checkInputs = [ valgrind ];

```suggestion

  checkInputs = [
    valgrind
  ];
```
