From: "martin-frbg" <martin-frbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sat, 13 Feb 2021 19:46:56 +0000
Message-ID: <113021.c778668618@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-778668618
X-GitHub-Login: martin-frbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to specify `-DBUILD_TESTING=ON` for cmake to build the testsuite. (And similarly, have -frecursive/-Mrecursive or whatever your compiler uses to request re-entrant code support in your FFLAGS or CMAKE_Fortran_FLAGS to avoid the potential problems in multithreaded contexts. For gmake, this is predefined in the various sample make.inc files provided in INSTALL). The increased stacksize is only required for some DOUBLE COMPLEX parts of the testsuite (which will segfault otherwise)
