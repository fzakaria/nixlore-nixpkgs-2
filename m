From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: init at 4.6.2
Date: Mon, 01 Nov 2021 13:25:10 +0000
Message-ID: <144102.rc740207614@nixpkgs.nixlore.dev>
In-Reply-To: <144102.patch.906f63375853@nixpkgs.nixlore.dev>
References: <144102@nixpkgs.nixlore.dev> <144102.patch.906f63375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144102#discussion_r740207614
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # - QuTiP tries to access the home directory to create an rc file for us.
> +  # This of course fails and therefore, we provide a writable temp dir as HOME.
> +  # - We need to go to another directory to run the tests from there.
> +  # This is due to the Cython-compiled modules not being in the correct location
> +  # of the source tree.
> +  # - For running tests, see:
> +  # https://qutip.org/docs/latest/installation.html#verifying-the-installation
> +  checkPhase = ''

The test phase scales up pretty big w.r.t. to the number of used CPUs, which can lead to trouble on build nodes with a lot of cores. Limiting the numbers of cores might be a good idea:
```suggestion
  checkPhase = ''
    export OMP_NUM_THREADS=$NIX_BUILD_CORES
```
