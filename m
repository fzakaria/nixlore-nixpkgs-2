From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 13 Apr 2021 16:03:22 +0000
Message-ID: <117881.rc612582636@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612582636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.6/0005-nix-Enable-parallel-unit-tests-for-sandbox.patch b/pkgs/development/compilers/julia/patches/1.6/0005-nix-Enable-parallel-unit-tests-for-sandbox.patch
> @@ -0,0 +1,30 @@
> [...]
> ++++ b/test/runtests.jl
> +@@ -83,8 +83,9 @@ prepend!(tests, linalg_tests)
> + import LinearAlgebra
> + cd(@__DIR__) do
> +     n = 1
> +-    if net_on
> +-        n = min(Sys.CPU_THREADS, length(tests))
> ++    if net_on || haskey(ENV, "NIX_BUILD_CORES")

Is this a “sane” way to detect the Nix build environment? I was not able to come up with something more clever.
