From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BLAS/LAPACK switching mechanism does not work
Date: Tue, 28 Jul 2020 11:58:08 +0000
Message-ID: <93977.c664997587@nixpkgs.nixlore.dev>
In-Reply-To: <93977@nixpkgs.nixlore.dev>
References: <93977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93977#issuecomment-664997587
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acutally I just did a deep-dive into pkgs/build-support/alternatives/blas/default.nix and pkgs/build-support/alternatives/lapack/default.nix, and recognized that the derivation is picking up the lib from the provider so it might be good then.

When the package was built first, I got rather confused, becase in the configuration phase, libmkl_rt, libblas and liblapack are "found" (I must admit that first I did not even realize that the libmkl_rt was not from the MKL pacakge, just found it later):
```
-- Found MKL libraries: /nix/store/7rj6swqgcs280j8g0hg24ggnm6skw46z-blas-3/lib/libmkl_rt.so
-- Found BLAS: /nix/store/7rj6swqgcs280j8g0hg24ggnm6skw46z-blas-3/lib/libblas.so
-- Found LAPACK: /nix/store/rrdvhm1kq61pr0b462arwf0g0v4dllyi-lapack-3/lib/liblapack.so
```
And when I saw libblas.so linked instead of libmkl_rt.so, I was expecting that it is something different - even if I saw libmkl_rt is symlinked as libblas, etc, the size was different (I assume it is because of patchElf, which, to my understanding, is actually not allowed for MKL - or do I misunderstand something here?). Probably I also got confused by the name blas-3 since the netlib implementation has this as libname - so I was assuming that it is the netlib implementation (actually that is called blas-reference but this is again a bit confusing).

Unfortunately there are quite a few packages that we use which depend on blas/lapack and switching onto MKL caused seg faults and very weird observed behavioras well as the build logs of e.g. armadillo give me the false impression that it is not MKL that was linked.

So it looks like that there is no real issue with this, I wonder if it would be possible to make it more clear which implementation when a certain package has been built.
