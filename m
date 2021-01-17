From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 11:00:41 +0000
Message-ID: <109565.rc559156729@nixpkgs.nixlore.dev>
In-Reply-To: <109565.rc559097213@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.rc559097213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559156729
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vbaf4vrxahylyp8zrlw5dx1d2faajp926c3pl5i1wlkp1yll62b";
> +  };
> +
> +  # No tests included.
> +  doCheck = false;

Given how sparse the test suite is (one file basically https://github.com/executablebooks/sphinx-autobuild/blob/master/tests/test_ignore.py ). I don't see much of a benefit of building off of a git checkout over the sdist from PyPI.
