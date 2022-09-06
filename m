From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 06 Sep 2022 09:08:56 +0000
Message-ID: <188948.rc963458464@nixpkgs.nixlore.dev>
In-Reply-To: <188948.rc958924512@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.rc958924512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r963458464
X-GitHub-Login: markuskowa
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

I think that `propagatedBuildInputs` could be the simpler solution here(?):
* Yes, a package that uses `libvdwxc` does not need `fftw` will be offered `fftw`. However, this should not hurt either.
* With `fftwMpi` in `propagatedBuildInputs` you can even remove `fftw` altogether from the `gpaw` inputs, and it is guaranteed that `gpaw` will get the right `fftw` version.
* Using `pasthru` is more complex: anyone building a new package needs to lookup `libvdwxc`'s passthru flags to get the `fftw` right.

Btw.: I think we can even define a top-level `fftwMpi` attribute now.
