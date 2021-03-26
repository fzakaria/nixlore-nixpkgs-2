From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 18:58:54 +0000
Message-ID: <117614.rc602525665@nixpkgs.nixlore.dev>
In-Reply-To: <117614.rc602523952@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.rc602523952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602525665
X-GitHub-Login: rmcgibbo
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

Well, hopefully they'll have a new release that fixes it :P
