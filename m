From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pbr: enable tests, adopt into openstack team
Date: Mon, 13 Sep 2021 17:06:19 +0000
Message-ID: <137566.rc707525246@nixpkgs.nixlore.dev>
In-Reply-To: <137566.patch.01bd54a0aa3f@nixpkgs.nixlore.dev>
References: <137566@nixpkgs.nixlore.dev> <137566.patch.01bd54a0aa3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137566#discussion_r707525246
X-GitHub-Login: superherointj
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

Replace `doCheck = false;` with:
```
  installCheckPhase = ''
    $out/bin/pbr --version | grep ${version} > /dev/null
  '';
```
It overwrites checkPhase + tests for version.
