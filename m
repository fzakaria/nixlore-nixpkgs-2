From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv4 depends on multiple versions of OpenBLAS, segfaults when used with scipy
Date: Thu, 20 Oct 2022 13:21:01 +0000
Message-ID: <196653.c1285529767@nixpkgs.nixlore.dev>
In-Reply-To: <196653@nixpkgs.nixlore.dev>
References: <196653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196653#issuecomment-1285529767
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this [section](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack) of the nixpkgs manual 
> For BLAS/LAPACK switching to work correctly, all packages must depend on blas or lapack. This ensures that only one BLAS/LAPACK library is used at one time. There are two versions of BLAS/LAPACK currently in the wild, LP64 (integer size = 32 bits) and ILP64 (integer size = 64 bits). The attributes blas and lapack are LP64 by default. Their ILP64 version are provided through the attributes blas-ilp64 and lapack-ilp64.

opencv4 incorrectly depends on openblas, and should depend on blas instead. At the same time, scipy inherits blas passthru from numpy, which in turn accepts blas and lapack as recommended by the manual.
It seems to me, that right solution would be to follow the manual and switch to blas. @mdaiter , @basvandijk , what do you think?
