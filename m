From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-sonic: init at 0.7.7
Date: Thu, 01 Oct 2020 03:41:18 +0000
Message-ID: <99219.rc497966516@nixpkgs.nixlore.dev>
In-Reply-To: <99219.r499988486@nixpkgs.nixlore.dev>
References: <99219@nixpkgs.nixlore.dev> <99219.r499988486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99219#discussion_r497966516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonic/default.nix b/pkgs/development/python-modules/pysonic/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  disabled = pythonOlder "3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4cea42a2b0dc2ed0fd8568d6bf0509cfa2675a8b1c347ce9364a00881ebc0272";
> +  };
> +
> +  doCheck = false;

If the upstream project has no tests add a comment to indicate that.

If there are no tests you should at least add a `pythonImportsCheck`, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck.
