From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: init at 4.6.2
Date: Fri, 05 Nov 2021 13:10:42 +0000
Message-ID: <144102.rc743647606@nixpkgs.nixlore.dev>
In-Reply-To: <144102.patch.906f63375853@nixpkgs.nixlore.dev>
References: <144102@nixpkgs.nixlore.dev> <144102.patch.906f63375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144102#discussion_r743647606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # This is due to the Cython-compiled modules not being in the correct location
> +  # of the source tree.
> +  # - For running tests, see:
> +  # https://qutip.org/docs/latest/installation.html#verifying-the-installation
> +  checkPhase = ''
> +    export OMP_NUM_THREADS=$NIX_BUILD_CORES
> +    export HOME=$(mktemp -d)
> +    mkdir -p test && cd test

This should be in two lines instead of using &&.
