From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 19:13:56 +0000
Message-ID: <117614.rc602533306@nixpkgs.nixlore.dev>
In-Reply-To: <117614.rc602523952@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.rc602523952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602533306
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

True, but you should at least get rid of the parentheses.
