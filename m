From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.ldap: disable failing test
Date: Mon, 14 Nov 2022 14:49:55 +0000
Message-ID: <201190.rc1021636359@nixpkgs.nixlore.dev>
In-Reply-To: <201190.patch.34cbd7bf13ee@nixpkgs.nixlore.dev>
References: <201190@nixpkgs.nixlore.dev> <201190.patch.34cbd7bf13ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201190#discussion_r1021636359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -45,6 +45,10 @@ buildPythonPackage rec {
>      export SCHEMA="${openldap}/etc/schema"
>    '';
>  
> +  disabledTests = [
> +    "test_tls_ext_noca" # fails with openssl 3

```suggestion
    # https://github.com/python-ldap/python-ldap/issues/501
    "test_tls_ext_noca"
```
