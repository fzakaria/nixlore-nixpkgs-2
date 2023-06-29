From: "Luabee" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multiple-outputs.sh: Install static libraries into `$static->$dev->$out`
Date: Thu, 29 Jun 2023 18:43:12 +0000
Message-ID: <229758.c1613625127@nixpkgs.nixlore.dev>
In-Reply-To: <229758@nixpkgs.nixlore.dev>
References: <229758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229758#issuecomment-1613625127
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @Luabee -- the CUDA maintainer team sees this as a very useful feature for automatically splitting out static libraries from CUDA redistributable. A number of the redistributables we use include static and dynamic libraries and approach a gigabyte in size. Being able to split out static copies of the library would allow us to shave hundreds of megabytes!
> 
> What are your thoughts on the status of this PR? Do you see additional places for testing or improvement? I'd love to help if I can!

At this point all the functional changes are in place. I'm just blocked on a confusing build error in an instance of gcc which I'm not familiar with. `x86_64-unknown-linux-musl-stage-final-gcc-12.2.0.drv` Is failing to build with a strange error related to libatomic? See here: 

```error: builder for '/nix/store/j5dc89g78iw9p1la31i6wqv08ls5pryy-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0.drv' failed with exit code 2;
       last 10 log lines:
       > checking for __atomic_fetch_op for size 2... yes
       > checking for __atomic_fetch_op for size 4... yes
       > checking for __atomic_fetch_op for size 8... yes
       > checking for __atomic_fetch_op for size 16... no
       > checking whether byte ordering is bigendian... no
       > checking for the word size... 8
       > configure: error: Pthreads are required to build libatomic
       > make[1]: *** [Makefile:17005: configure-target-libatomic] Error 1
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1034: all] Error 2
       For full logs, run 'nix log /nix/store/j5dc89g78iw9p1la31i6wqv08ls5pryy-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/42hik4yb79bxlh8ddsnz3aavs84qpp80-x86_64-unknown-linux-musl-stage-final-gcc-wrapper-12.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2imh1444hs2yjy7izyr9fvivp2j0vz0b-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i4hf20pisp5vv3vvxdinl7k734211w7r-busybox-static-x86_64-unknown-linux-musl-1.36.0.drv' failed to build```
