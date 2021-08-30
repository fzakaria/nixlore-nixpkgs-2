From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Mon, 30 Aug 2021 18:12:46 +0000
Message-ID: <136209.rc698701038@nixpkgs.nixlore.dev>
In-Reply-To: <136209.patch.e02b80996920@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev> <136209.patch.e02b80996920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209#discussion_r698701038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "92c4f79256a54270e0402ba16a2f92d0b3c15c8f4410cb9c57127067c215741f";
> +  };
> +
> +  propagatedBuildInputs = [ docutils ];
> +

The upstream repo contains a [test](https://github.com/myint/rstcheck/blob/master/test_rstcheck.py). If possible then we should execute that test otherwise add `doCheck = false;`.

Add `pythonImportsCheck` as a safe-guard.
