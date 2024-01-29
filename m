From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Mon, 29 Jan 2024 21:48:45 +0000
Message-ID: <240591.c1915632100@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-1915632100
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to start approaching upstream in this as OpenBLAS is like 3 libraries down the dependency tree.

The nixpkgs manual [BLAS/LAPACK section](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack) suggests using LD_LIBRARY_PATH to select a different BLAS implementation at runtime:

> ```sh
> $ LD_LIBRARY_PATH=$(nix-build -A mkl)/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH nix-shell -p octave --run octave
> ```

One could of course use an overlay to override BLAS, but that triggers a huge number of rebuilds on most systems.  I'm going to see if I can get something working with LD_LIBRARY_PATH.
