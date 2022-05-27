From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.einops: disable failing tests
Date: Fri, 27 May 2022 07:50:03 +0000
Message-ID: <174873.rc883360417@nixpkgs.nixlore.dev>
In-Reply-To: <174873.patch.f25d6a64ec27@nixpkgs.nixlore.dev>
References: <174873@nixpkgs.nixlore.dev> <174873.patch.f25d6a64ec27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174873#discussion_r883360417
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
> @@ -26,38 +31,47 @@ buildPythonPackage rec {
> [...]
> -    export HOME=$TMPDIR
> -
> +  preCheck = ''
> +     export HOME=$(mktemp -d);
> +    
>      # Prevent hangs on PyTorch-related tests, see
>      # https://discuss.pytorch.org/t/pytorch-cpu-hangs-on-nn-linear/17748/4
> -    export OMP_NUM_THREADS=1

That `OMP_NUM_THREADS=1` export can be safely removed if backends aren't tested (PyTorch and Tensorflow can be removed from `checkInputs` for the same reason). It was an attempt to make PyTorch tests pass, but they still sometimes fail.
