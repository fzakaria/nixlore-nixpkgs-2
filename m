From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build fortran programs that link to HDF5-fortran
Date: Mon, 21 Aug 2023 12:27:25 +0000
Message-ID: <248503.c1686234996@nixpkgs.nixlore.dev>
In-Reply-To: <248503@nixpkgs.nixlore.dev>
References: <248503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248503#issuecomment-1686234996
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix worked! Closing.

Had to meddle with the flags a bit more (<https://github.com/nialov/nix-extra/blob/52df84bcce588bf0a1f9ac1861a00e67ccac9b1f/overlays/packages/pflotran/default.nix#L17>) but eventually got it working.

This was partly due to me also needing `mpi` support in `hdf5` which did not work from the `nixpkgs` version of `hdf5` (`fortran` and `mpi` support could not both be enabled at the same time or else it did not build correctly). I found a workaround by using `hdf5` package definition from here: <https://github.com/kilzm/lmix/blob/50f6805406d69e2f383f575a77eb13620c06d164/pkgs/HDF5/default.nix> and overriding it like so: <https://github.com/nialov/nix-extra/blob/52df84bcce588bf0a1f9ac1861a00e67ccac9b1f/overlays/default.nix#L97>.

Probably forgetting something but eventually things started working :D.
