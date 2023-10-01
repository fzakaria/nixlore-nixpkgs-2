From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 07:27:09 +0000
Message-ID: <257452.c1741989291@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1741989291
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some changes to try to get `cl-duckdb` building, which included adding @ak-coram's `frugal-uuid` and `trivial-clock` packages. I didn't manage to get the latter building, strangely: `nix-build -A sbclPackages.trivial-clock` reports the following:
```
this derivation will be built:
  /nix/store/fw15hlj77fa88wl5wqgjfgi03x8982p5-trivial-clock-trunk.drv
building '/nix/store/fw15hlj77fa88wl5wqgjfgi03x8982p5-trivial-clock-trunk.drv'...
unpacking sources
unpacking source archive /nix/store/17c0piki2fd932r63z8mlar2i1p27hbm-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
This is SBCL 2.3.8.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #<PACKAGE "NIX-CL-USER">
* #<PACKAGE "NIX-CL-USER">
* T
* LOAD-SYSTEMS
* BUILD FAILED: Component "trivial-clock" not found
error: builder for '/nix/store/fw15hlj77fa88wl5wqgjfgi03x8982p5-trivial-clock-trunk.drv' failed with exit code 1;
       last 10 log lines:
       >
       > SBCL is free software, provided as is, with absolutely no warranty.
       > It is mostly in the public domain; some portions are provided under
       > BSD-style licenses.  See the CREDITS and COPYING files in the
       > distribution for more information.
       > * #<PACKAGE "NIX-CL-USER">
       > * #<PACKAGE "NIX-CL-USER">
       > * T
       > * LOAD-SYSTEMS
       > * BUILD FAILED: Component "trivial-clock" not found
```
Any guesses? Obviously with Nix we're manually adding in the depended-upon libraries, but I can't see that I've messed anything up.
