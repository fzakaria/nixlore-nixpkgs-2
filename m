From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensimplex: init at 0.3
Date: Thu, 15 Jul 2021 17:18:05 +0000
Message-ID: <130276.rc670664757@nixpkgs.nixlore.dev>
In-Reply-To: <130276.patch.82557a7f9445@nixpkgs.nixlore.dev>
References: <130276@nixpkgs.nixlore.dev> <130276.patch.82557a7f9445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130276#discussion_r670664757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "lmas";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "idF5JQGnAye6z3c3YU9rsHaebB3rlHJfA8vSpjDnFeM=";
> +  };
> +
> +  checkInputs = [ autopep8 coverage nose pycodestyle twine ];
> +  checkPhase = "make test";

```suggestion
  checkPhase = ''
    nosetests tests/
  '';
```
we do not want to generate converage.
