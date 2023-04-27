From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cryptography: don't depend on pytest-benchmark
Date: Thu, 27 Apr 2023 11:20:59 +0000
Message-ID: <228439.rc1179006006@nixpkgs.nixlore.dev>
In-Reply-To: <228439.patch.ea547c89730a@nixpkgs.nixlore.dev>
References: <228439@nixpkgs.nixlore.dev> <228439.patch.ea547c89730a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228439#discussion_r1179006006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -79,7 +82,9 @@ buildPythonPackage rec {
>      "--disable-pytest-warnings"
>    ];
>  
> -  disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +  disabledTestPaths = [
> +    "tests/bench"

```suggestion
    # save compute by not running benchmarks
    "tests/bench"
```
