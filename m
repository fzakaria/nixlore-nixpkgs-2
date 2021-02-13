From: "martin-frbg" <martin-frbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sat, 13 Feb 2021 21:45:34 +0000
Message-ID: <113021.c778682477@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-778682477
X-GitHub-Login: martin-frbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests only segfault for me if I add `-DCMAKE_Fortran_FLAGS=-frecursive`, so I omitted it here.

Yes - the frecursive (which is necessary for the library to work correctly in  multithreaded contexts - has the side effect of moving a big array of test input in one of the lapack-test executables onto the stack. Currently discussing in Reference-LAPACK if/how to remove that option when building the testsuite. Recommendation for now is to build with `-frecursive` if you expect users to link to the library from multithreaded code, and either live with the test segfaults or lift the OS default stacksize iimitation with  `ulimit -s unlimited` before running the testsuite.
