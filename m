From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.typish: init at 1.9.3
Date: Fri, 12 Aug 2022 03:11:31 +0000
Message-ID: <167795.rc944082347@nixpkgs.nixlore.dev>
In-Reply-To: <167795.rc939472923@nixpkgs.nixlore.dev>
References: <167795@nixpkgs.nixlore.dev> <167795.rc939472923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167795#discussion_r944082347
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typish/default.nix b/pkgs/development/python-modules/typish/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "typish";
> +  version = "1.9.3";
> +  format = "wheel";

Switched it to pull from source and run tests.  One of the tests unfortunately depends on a super old version of `nptyping` which appears to circular depend back on `typish`.  All the other tests pass.
