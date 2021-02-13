From: "christoph-conrads" <christoph-conrads@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sat, 13 Feb 2021 19:21:30 +0000
Message-ID: <113021.c778665496@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-778665496
X-GitHub-Login: christoph-conrads
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the python dependency is only needed for tests, but they do not work,
we can just remove it.
> 
> It would obviously be better to enable them instead, but lapack seems to
have 3 semi-incompatible build systems, and the tests seem to only work
with the Makefiles, which we do not and probably also do not want to
use.

The tests work with both the pure Makefile build and the CMake-based build but
* the pure Makefile approach builds the code with the gfortran parameter `-frecursive` causing large stack allocations (on some systems the stack limit must be increased with `ulimit -s 65536`),
* the CMake build just works but may crash when certain functions are called concurrently.

The Python dependency is superfluous though. It just pretty prints the result and only when the pure Makefile build is executed.
