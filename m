From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg2cffi: run tests
Date: Mon, 04 Sep 2023 08:37:57 +0000
Message-ID: <253151.rc1314617407@nixpkgs.nixlore.dev>
In-Reply-To: <253151.patch.03eabb40f6f9@nixpkgs.nixlore.dev>
References: <253151@nixpkgs.nixlore.dev> <253151.patch.03eabb40f6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253151#discussion_r1314617407
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -38,9 +39,18 @@ buildPythonPackage rec {
> [...]
>    sphinxRoot = "doc/src";
>  
> -  # Requires setting up a PostgreSQL database
> +  # test suite breaks at some point with:
> +  #   current transaction is aborted, commands ignored until end of transaction block
>    doCheck = false;
>  
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
I believe that using `nativeCheckInputs` would be more semantically correct
