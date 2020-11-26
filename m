From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Thu, 26 Nov 2020 17:04:15 +0000
Message-ID: <101447.c734407716@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-734407716
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [this commit](https://github.com/collares/nixpkgs/commit/78e715dc58f386a48e237c2ad9389dcf0f9b5065) on top of the current PR, I get some "file not found" errors from the doctest harness and some failing tests but mostly the testsuite runs fine. Feel free to use anything from this commit.

Here's [the full output of the test run](https://gist.githubusercontent.com/collares/2ddeeda464f7ac0a016a8191acf023d1/raw/5fc557d05a04ed43113d523ebbd23b2e036905a0/results.txt). 11 files have failing tests. Based on timokau's suggestion, here's a command to only run tests from failing files, together with possible causes for the failures:

```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ 
"src/doc/en/reference/spkg/conf.py"  # Need to port https://git.sagemath.org/sage.git/patch/src/doc/en/reference/spkg?id=6257875c9aabcd730c3ba3801f9eb2e458d336d8
"src/sage/env.py"                    # checks if (SAGE_ROOT, SAGE_LOCAL) matches for subprocesses, but it is (None, ${sage-src}/src) in env.py (see sage-src.nix) and (${sage-src}, ${sage-with-env}) in sage (see sage-env.nix). See https://trac.sagemath.org/ticket/21707
"src/sage/features/__init__.py"      # tries to run the sage binary and fails
"src/sage/interfaces/tests.py"       # tries to run the sage binary and fails
"src/sage/tests/cmdline.py"          # tries to run the sage binary and fails
"src/sage/tests/startup.py"          # tries to run the sage binary and fails
"src/sage/libs/giac/giac.pyx"        # nixpkgs has giac 1.5.0-21, sage 9.2 uses 1.5.0-87
"src/doc/en/thematic_tutorials/sandpile.rst" # dict ordering (key 0 gets printed last)
"src/sage/sandpiles/sandpile.py"             # dict ordering (key 0 gets printed last)
"src/sage/symbolic/expression.pyx"   # https://trac.sagemath.org/ticket/30122
"src/sage/rings/rational.pyx"        # sage 9.2 uses gmpy2 2.1.0b5 (fixes https://github.com/aleaxit/gmpy/issues/237)
]; }'
```
The above command takes under 2 minutes to run on my old laptop, so testing should be fast.
