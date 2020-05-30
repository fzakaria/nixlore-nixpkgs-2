From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13: The lapackProvider couldn't link liblapack.so
Date: Sat, 30 May 2020 07:48:23 +0000
Message-ID: <89155.c636294428@nixpkgs.nixlore.dev>
In-Reply-To: <89155@nixpkgs.nixlore.dev>
References: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155#issuecomment-636294428
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default setting of Blas/ALTS. it has been changed to 
```
 "LIBBLAS=-lblas"
 "LIBLAPACK=-llapack"
```

So, Does the  args `assert blas.implementation == "openblas" && lapack.implementation == "openblas";` need to replace ` assert (!blas.isILP64) && (!lapack.isILP64);` ? also, adding the `openblas` in buildInputs and changing default blas.implementation to `openblas`. 

fixed liblapack link by https://github.com/GTrunSec/nixpkgs/commit/84c9fd7c468982bef3238d5363d7b1b5977f1f1f
