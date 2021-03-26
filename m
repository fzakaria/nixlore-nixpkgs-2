From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 08:51:35 +0000
Message-ID: <117614.rc602109245@nixpkgs.nixlore.dev>
In-Reply-To: <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602109245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap/default.nix b/pkgs/development/python-modules/ldap/default.nix
> @@ -13,18 +13,23 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ pyasn1 pyasn1-modules ];
>  
> +  checkInputs = lib.optional (isPy27 || isPy27) pytest;

```suggestion
  checkInputs = lib.optional (isPy27 || isPyPy) pytestCheckHook;
```
Why do we use pytest on Python 2.7?
