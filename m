From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 04 Nov 2021 22:13:58 +0000
Message-ID: <144253.rc743239654@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r743239654
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -28,12 +31,57 @@ buildPythonPackage rec {
> [...]
> +    export OMP_NUM_THREADS=$NIX_BUILD_CORES
> +    export PYSCF_CONFIG_FILE=$(pwd)/pyscf/pyscf_config.py
> +  '';
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests pyscf/ -v \
> +        --exclude-dir=examples --exclude-dir=pyscf/pbc/grad \

(optional): these excludes can be passed as environment variables, e.g. ``NOSE_EXCLUDE=["test_bz", "h2o_vdz", ...];``

This allows commenting the individual tests better (i.e. this is actually broken, this is slow, etc.)

Env var names/options correlation can be found here: https://nose.readthedocs.io/en/latest/usage.html#options
