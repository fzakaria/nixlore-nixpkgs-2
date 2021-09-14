From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pbr: enable tests, adopt into openstack team
Date: Tue, 14 Sep 2021 11:45:16 +0000
Message-ID: <137566.rc708184880@nixpkgs.nixlore.dev>
In-Reply-To: <137566.rc707514282@nixpkgs.nixlore.dev>
References: <137566@nixpkgs.nixlore.dev> <137566.rc707514282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137566#discussion_r708184880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -11,13 +16,19 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ setuptools ];
>  
> -  # circular dependencies with fixtures
> +  # check in passthru.tests.pytest to escape infinite recursion with fixtures
>    doCheck = false;
> +
> +  passthru.tests = {
> +    pytest = callPackage ./tests.nix { };

That doesn't change anything but you are right.
