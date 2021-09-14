From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pbr: enable tests, adopt into openstack team
Date: Tue, 14 Sep 2021 11:44:51 +0000
Message-ID: <137566.rc708184562@nixpkgs.nixlore.dev>
In-Reply-To: <137566.rc707525246@nixpkgs.nixlore.dev>
References: <137566@nixpkgs.nixlore.dev> <137566.rc707525246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137566#discussion_r708184562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -11,13 +16,19 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ setuptools ];
>  
> -  # circular dependencies with fixtures
> +  # check in passthru.tests.pytest to escape infinite recursion with fixtures
>    doCheck = false;

We already run the tests in passthru and have an import check. This does not really add anything and usually is only used if there are not tests and you can't do an import check because it is a for example a go binary.
