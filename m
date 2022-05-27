From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.einops: disable failing tests
Date: Fri, 27 May 2022 08:02:04 +0000
Message-ID: <174873.rc883370021@nixpkgs.nixlore.dev>
In-Reply-To: <174873.rc883363856@nixpkgs.nixlore.dev>
References: <174873@nixpkgs.nixlore.dev> <174873.rc883363856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174873#discussion_r883370021
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
> @@ -26,38 +31,47 @@ buildPythonPackage rec {
> [...]
> +  preCheck = ''
> +     export HOME=$(mktemp -d);
> +    
>      # Prevent hangs on PyTorch-related tests, see
>      # https://discuss.pytorch.org/t/pytorch-cpu-hangs-on-nn-linear/17748/4
> -    export OMP_NUM_THREADS=1
> -
> -    nosetests -v -w tests

`nose` is unmaintained for 7 years now and the "pytest eco-system" in nixpkgs has features which makes the handling of tests simpler.
