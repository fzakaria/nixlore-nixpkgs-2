From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 09:53:46 +0000
Message-ID: <216577.c1438178749@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438178749
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to be connected to the Fortran compiler. This works:
> 
> ```
> openmm = callPackage ../development/libraries/science/chemistry/openmm {
>   gfortran = gfortran11;
>  };
> ```

Nice that this works. Still I am surprised, as using `clangStdenv` without replacing the gfortran was enough. However, gfortran also seems to include gcc and g++ in PATH. 

> Good catch - does it make sense to do a PR to fix it or investigate the failure upstream?

For now I will make a nixpkgs PR with the gfortran11 and gcc11Stdenv to get it working here again. I will try to reproduce this on Debian with the GCC12 to see if this is purely a Nix problem or not.
