From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13: The lapackProvider couldn't link liblapack.so
Date: Fri, 29 May 2020 11:26:18 +0000
Message-ID: <89155.c635921365@nixpkgs.nixlore.dev>
In-Reply-To: <89155@nixpkgs.nixlore.dev>
References: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155#issuecomment-635921365
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the julia expression is a bit of a mess, but as we are currently downloading all the dependencies anyway from the Julia website, we can probably just use the libraries provided by julia.  The relevant lines in the julia expression are these:

      "USE_SYSTEM_BLAS=1"
      "USE_BLAS64=${if openblas.blas64 then "1" else "0"}"
      "LIBBLAS=-lopenblas"
      "LIBBLASNAME=libopenblas"

      "USE_SYSTEM_LAPACK=1"
      "LIBLAPACK=-lopenblas"
      "LIBLAPACKNAME=libopenblas"
