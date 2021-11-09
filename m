From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:20:24 +0000
Message-ID: <144253.rc745784225@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc743239654@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc743239654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745784225
X-GitHub-Login: sheepforce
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

Yes, was available :open_mouth: I am also a little bit lost there, as I can't find the difference to you version. Anyway, I'm approaching an end with getting the test suite to run. I will mention you, when everything *finally* runs for a final look :slightly_smiling_face:
