From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 18:56:11 +0000
Message-ID: <117614.rc602523952@nixpkgs.nixlore.dev>
In-Reply-To: <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602523952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap/default.nix b/pkgs/development/python-modules/ldap/default.nix
> @@ -13,20 +14,22 @@ buildPythonPackage rec {
> [...]
>      export SLAPD="${openldap}/libexec/slapd"
>      export SCHEMA="${openldap}/etc/schema"
> -
> -    py.test
>    '';
>  
> +  # See https://github.com/python-ldap/python-ldap/issues/407
> +  disabledTests = lib.optionals (isPy39) [

```suggestion
  disabledTests = lib.optionals (pythonAtLeast "3.9") [
```
It will probably also break with 3.10
