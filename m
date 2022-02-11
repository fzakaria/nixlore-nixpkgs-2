From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Fri, 11 Feb 2022 17:55:44 +0000
Message-ID: <158484.c1036466615@nixpkgs.nixlore.dev>
In-Reply-To: <158484@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#issuecomment-1036466615
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sheepforce Thanks for taking a look at it.

Thanks for this super nice extension :slightly_smiling_face: 


> `lib-flame` seems to be not yet perfectly 100% compatible LAPACK interface, so that only some packages will build.
> From what I have seen: I think that a lot of combinations will not build.

OK, thats true :) For ScaLAPACK I think that is somehow unfortunate, as it is a quite interesting package. However, there is https://developer.amd.com/amd-aocl/scalapack/ from AMD. Next step making a unified ScaLAPACK interface? :sweat_smile: For now we can live with this, I think.

> 

> > numpy: fails with an attribute error due to name conflicts
> 
> Not sure where this comes from?

I think this comes from [here](https://github.com/NixOS/nixpkgs/blob/ccb806afd7146c448be501c46561632fcc7d6ffb/pkgs/development/python-modules/numpy/default.nix#L23) and [here](https://github.com/NixOS/nixpkgs/blob/ccb806afd7146c448be501c46561632fcc7d6ffb/pkgs/development/python-modules/numpy/default.nix#L34).
`blas.implementation` evaluates simply to `blas` and the key in the dict is not unique anymore.
