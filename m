From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 11 Apr 2022 13:43:47 +0000
Message-ID: <148539.c1095070855@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1095070855
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this command on aarch64-linux, which is the packages previous, plus the ones changed by this PR, minus the ones that are tagged as unsupported:

```
nix build -j4 -f . arpack python3.pkgs.{numpy,scipy} openblas suitesparse sundials liblapack fftw{,Float} mpich cholmod-extra qcdnum qrupdate netcdffortran
```

Unfortunately, it looks like the new flags cause `mpich` to break with `gfortran9`. Last log lines:
```
error: builder for '/nix/store/gimba1a9akbnm0vrpgqppinky8kf03jx-mpich-4.0.1.drv' failed with exit code 1;
checking whether Fortran 77 compiler accepts option -O2... no
checking how to get verbose linking output from gfortran... configure: WARNING: compilation failed

checking for Fortran 77 libraries of gfortran... 
checking whether gfortran accepts the FLIBS found by autoconf... no
checking for valid entries in FLIBS... 
checking whether gcc links with FLIBS found by autoconf... yes
checking whether Fortran 77 and C objects are compatible... no
checking for file... no
checking for linker for Fortran main program... configure: error: Could not determine a way to link a Fortran test program!
```

Can those flags be made conditional on aarch64-linux or the `gfortran` version? Or possibly `mpich` upgraded like @markuskowa suggested? Everything else builds and passes tests, though I didn't check operation of the binaries.
