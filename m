From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Wed, 31 Aug 2022 14:28:31 +0000
Message-ID: <188948.rc959658751@nixpkgs.nixlore.dev>
In-Reply-To: <188948.rc958924512@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.rc958924512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r959658751
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3882,6 +3882,10 @@ in {
>  
>    gpapi = callPackage ../development/python-modules/gpapi { };
>  
> +  gpaw = callPackage ../development/python-modules/gpaw {
> +    fftw = pkgs.fftw.override { enableMpi = true; };

Hm, I am not sure about this one. The point here is that libvdwxc requires FFTW, not necessarily with MPI support, on its own. GPAW however does require FFTW with MPI support and the libvdwxc that GPAW uses then also needs fftw with mpi support.

But an hypothetical other package (not that I am aware of one) that utilises libvdwxc that does not require fftw directly has no use for its propagated fftw.

Maybe a better alternative is to make MPI optional in libvdwxc 
```nix
{..., 
fftw,
mpi,
enableMpi ? true
}:

let fftwMpi = fftw.override { enableMpi = true; };

in stdenv.mkDerivation {
  ...
  buildInputs = [ ... ] ++ if enableMpi then [fftwMpi mpi] else [fftw];
}
```

and in gpaw
```nix
{..., 
fftw,
libvdwxc
}:
let libvdwxcMpi = libvdwxc.override { enableMpi = true; };
    fftwMpi = fftw.override { enableMpi = true; };
...
```

Also not optimal but maybe better?
