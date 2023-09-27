From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Wed, 27 Sep 2023 05:48:21 +0000
Message-ID: <256009.rc1338072298@nixpkgs.nixlore.dev>
In-Reply-To: <256009.rc1336328616@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.rc1336328616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1338072298
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-SXHGoBD3fxR+zb7JWT8tkYfD+2Nliw9ewI9Me+I4dCU=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

Added the imports check!

To be able to run the tests, I had to change to fetching the sources from GitHub, as the sources from PyPI don't include the tests.

I also had to disable several tests that try to do networking. Let me know if there's a way to be able to run these that I'm not aware of.
