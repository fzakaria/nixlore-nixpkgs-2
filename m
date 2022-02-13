From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Sun, 13 Feb 2022 11:47:45 +0000
Message-ID: <158484.c1038047937@nixpkgs.nixlore.dev>
In-Reply-To: <158484@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#issuecomment-1038047937
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, thats true :) For ScaLAPACK I think that is somehow unfortunate, as it is a quite interesting package. However, there is https://developer.amd.com/amd-aocl/scalapack/ from AMD. Next step making a unified ScaLAPACK interface? sweat_smile For now we can live with this, I think.

I think the ScaLAPACK interface should already be very uniform. The amd version is just forked from the reference implementation. This could probably be done by just renaming the attributes, like we do for MPI. I did try to build amd-scalapack, but did not succeed yet.

> I think this comes from [here](https://github.com/NixOS/nixpkgs/blob/ccb806afd7146c448be501c46561632fcc7d6ffb/pkgs/development/python-modules/numpy/default.nix#L23) and [here](https://github.com/NixOS/nixpkgs/blob/ccb806afd7146c448be501c46561632fcc7d6ffb/pkgs/development/python-modules/numpy/default.nix#L34).
blas.implementation evaluates simply to blas and the key in the dict is not unique anymore.

OK, I see now where it comes from. I leave this up someone else to adapt numpy to this particular case.
