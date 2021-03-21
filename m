From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mplfinance: init at 0.12.7a7
Date: Sun, 21 Mar 2021 00:03:34 +0000
Message-ID: <116728.rc598197390@nixpkgs.nixlore.dev>
In-Reply-To: <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev> <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728#discussion_r598197390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-pATiprTELt8GrEkeKjILPfpdNDVoex5t+Mc+6Gg7cPY=";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib pandas ];
> +

```suggestion

  # tests are only included on GitHub where this version misses a tag
  # and half of them fail
  doCheck = false;

  pythonImportsCheck = [ "mplfinance" ];

```
