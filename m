From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pbr: enable tests, adopt into openstack team
Date: Tue, 14 Sep 2021 13:12:19 +0000
Message-ID: <137566.rc708254122@nixpkgs.nixlore.dev>
In-Reply-To: <137566.rc707525246@nixpkgs.nixlore.dev>
References: <137566@nixpkgs.nixlore.dev> <137566.rc707525246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137566#discussion_r708254122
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

I understand this is not critical. It was just a suggestion (as always is).
As I understood, `import check` only checks for module not CLI application.
This works in Python too. I have tested it.
I found it useful in cases where:
* Package hash hasn't been properly updated. It triggers.
* Upstream has messed up versions. (As happened here to a package I maintain: https://github.com/temporalio/temporal/pull/1744)
* This is the manual test I do when testing packages. I build, check version.

Should I stop adding this to every CLI application I package?
