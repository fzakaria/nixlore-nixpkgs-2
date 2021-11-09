From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:30:20 +0000
Message-ID: <144253.rc745795561@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745795561
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -28,12 +32,62 @@ buildPythonPackage rec {
> [...]
> +
> +    # This test is imported for some reason but not found. Explicitly point the PYTHONPATH to it.
> +    export PYTHONPATH=$PYTHONPATH:pyscf/adc/test/test_uadc
> +  '';
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests pyscf/ -v \

Maybe add a note about where these excludes are coming from (i.e. the CI). Just so it's not arbitrary that you're disabling a lot of tests
