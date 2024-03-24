From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Sun, 24 Mar 2024 10:39:05 +0000
Message-ID: <240591.c2016766118@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-2016766118
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha:
"OpenBLAS ignores `OPENBLAS_NUM_THREADS` and `GOTO_NUM_THREADS` when compiled with `USE_OPENMP=1`."
And in NixOS, OpenBLAS is configured to set `USE_OPENMP=1` on many platforms. So that's why `OMP_NUM_THREADS` is the one to set. But I've also found this:
https://github.com/NixOS/nixpkgs/blob/56528ee42526794d413d6f244648aaee4a7b56c0/pkgs/development/libraries/science/math/openblas/default.nix#L6-L13
So maybe forcing to use OpenBLAS with `singleThreaded = true` might be the proper solution here?
