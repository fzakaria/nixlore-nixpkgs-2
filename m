From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Fri, 28 Oct 2022 20:02:43 +0000
Message-ID: <198161.c1295412316@nixpkgs.nixlore.dev>
In-Reply-To: <198161@nixpkgs.nixlore.dev>
References: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161#issuecomment-1295412316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things to unpack here:

 - Grabbing the `default.nix` for the package you're interested in and running `callPackage` against it isn't the best approach to start modifying packages. Firstly if you look at where this package is referenced, `pkgs/top-level/all-packages.nix` approx line 17440 (file too big to link directly :cry:), you'll see it's being called with non-default values for the `pythonPackages` and `autoreconfHook` arguments. In this particular case it looks like it will be the `pythonPackages` not being `python3Packages` causing it to be called with python 2. (huh, you'd think we'd be should just change that to `python3Packages` by default now, I doubt our `gdal` packages have built with python 2 for ages).
   - If you're just looking to make a quick custom modification for yourself, I'd look at modifying the `gdal` package with the `.override` and/or `.overrideAttrs` functions, perhaps done in an overlay (https://nixos.org/manual/nixpkgs/stable/#chap-overlays).
   - If you're interested in developing an enhancement to contribute back to nixpkgs I would just clone the nixpkgs repo, hack away at the relevant files and build using e.g. `nix-build . -A gdal` from the repo root. This is how I work 99% of the time.
 - Let's look at adding the java bindings if we can find a neat way of exposing them without pulling in java for every gdal user.
 - WSL blimey best of luck.
