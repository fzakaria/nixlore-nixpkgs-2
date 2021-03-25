From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Thu, 25 Mar 2021 21:13:47 +0000
Message-ID: <117614.rc601843597@nixpkgs.nixlore.dev>
In-Reply-To: <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r601843597
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap/default.nix b/pkgs/development/python-modules/ldap/default.nix
> @@ -13,19 +13,20 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ pyasn1 pyasn1-modules ];
>  
> +  checkInputs = lib.optional isPy27 pytest;
>    buildInputs = [ openldap cyrus_sasl ];
>  
> -  checkInputs = [ pytest ];
> -
>    checkPhase = ''

Could add pre/post check hooks if it's not too much trouble :)
