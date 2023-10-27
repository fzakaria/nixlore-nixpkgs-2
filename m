From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MVAPICH segfaults Scalapack
Date: Fri, 27 Oct 2023 15:16:31 +0000
Message-ID: <258599.c1783089852@nixpkgs.nixlore.dev>
In-Reply-To: <258599@nixpkgs.nixlore.dev>
References: <258599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258599#issuecomment-1783089852
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried multiple things; building with `gcc8Stdenv` and `gfortran8`, directly using `openblasCompat` instead of the `blas` and `lapack` wrappers, downgrading the MVAPICH version, playing around with threading in mvapich, ... None of this changes anything. So I've just disabled the scalapack test suite and saw how far I can get. So, for example I've built CP2K and its dependencies with MVAPICH and a disabled  Scalapack test suite. And somewhat to my surprise every other test passes. CP2K works just fine, the fftw-mpi tests are fine, SIRIUS works as expected. So maybe in practice this is a non-issue? Or the error is in Scalapack rather than MVAPICH?
