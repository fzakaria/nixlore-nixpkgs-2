From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BLAS/LAPACK switching mechanism does not work
Date: Tue, 28 Jul 2020 08:09:32 +0000
Message-ID: <93977.c664847625@nixpkgs.nixlore.dev>
In-Reply-To: <93977@nixpkgs.nixlore.dev>
References: <93977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93977#issuecomment-664847625
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand your issue. The new blas package corresponds to the requested blasProvider, where the libraries are named e.g. `libblas.so.3` but are in fact a copy of the provider you asked for, so `libopenblasp-r0.3.10.so` in case of openblas. Is this not happening in case of MKL? Or is the issue that you cannot see from the file what blas it is?

Note I did notice that numpy depends on the openblas derivation (through lapack) as well as the blas wrapper derivation, which is bad for the closure size.
