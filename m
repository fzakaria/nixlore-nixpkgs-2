From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gasp: init at 0.6.1
Date: Fri, 11 Mar 2022 08:26:57 +0000
Message-ID: <163633.rc824488224@nixpkgs.nixlore.dev>
In-Reply-To: <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev> <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633#discussion_r824488224
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3h90H+E0pvDtpT/eQUsLjnnFholbxxk7K66exB6W3vo=";
> +  };
> +
> +  format = "pyproject";
> +
> +  doCheck = false;

The upstream repo contains [tests](https://codeberg.org/GASP/GASP_Code/src/branch/main/tests). Could you check if the tests can be executed by using the source from Codeberg instead of PyPI?

Please add `pythonImportsCheck` as additional safe-guard.
