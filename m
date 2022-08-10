From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Wed, 10 Aug 2022 06:32:08 +0000
Message-ID: <185808.c1210222718@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1210222718
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll describe my further debugging efforts here and might edit the post if I find something new:

Running

```
    cd tests/libslic3r
    make test_voronoi.cpp.i
    make test_voronoi.cpp.s
    wc CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.i
    wc CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.s
```

shows for bad (the https://github.com/NixOS/nixpkgs/commit/a0ebaa74318ec9a9e3cdb561c1b4ecce79e0054c commit) and good (https://github.com/NixOS/nixpkgs/commit/e682dd84cff5d2420fcc0a40508557477f6cc9d3 reverted)

good:

```
prusa-slicer>  219085  590541 6977122 CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.i
prusa-slicer>   861315  1666255 13943712 CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.s
```

bad:

```
prusa-slicer>  219085  590541 6977122 CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.i
prusa-slicer>  20531344  41439102 365065283 CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.s
```

I.e. the assembly file is a lot larger for `bad`.
