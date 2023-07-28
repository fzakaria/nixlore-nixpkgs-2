From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nccl-tests: init at 2.13.6
Date: Fri, 28 Jul 2023 04:00:40 +0000
Message-ID: <240015.rc1277066208@nixpkgs.nixlore.dev>
In-Reply-To: <240015.patch.c19e4174fbda@nixpkgs.nixlore.dev>
References: <240015@nixpkgs.nixlore.dev> <240015.patch.c19e4174fbda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240015#discussion_r1277066208
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/tests.nix b/pkgs/development/libraries/science/math/nccl/tests.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cp -r build/* $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tests to check both the performance and the correctness of NVIDIA NCCL operations.";
> +    homepage = "https://github.com/NVIDIA/nccl-tests";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.bsd3;

```suggestion
    license = licenses.bsd3;
    broken = !config.cudaSupport || (mpiSupport && mpi == null);
```

Use `broken` or `platforms` to avoid asserts breaking evaluation.

We can also check for `config.cudaSupport`, which was formally introduced in https://github.com/NixOS/nixpkgs/pull/224068.
