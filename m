From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Thu, 11 Aug 2022 20:07:09 +0000
Message-ID: <185808.c1212436927@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1212436927
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I have tested:

- Updating to the current 2.5.0-alpha3 version did not help
- playing with different CMake Flags didn't help with the exception of `-DSLIC3R_ASAN=ON` (see below for more info)
- removing some of the binaries in the culprit commit from the for loop didn't change a thing. Only removing all except `as` resulted in a finished build. I haven't tested all combinations, as every time it rebuilds basically the whole build system

When adding `-DSLIC3R_ASAN=ON` it adds the [Google AddressSanitizer](https://github.com/google/sanitizers/wiki/AddressSanitizer). This tool acts as an memory error detector (like leaks etc). When also adding `ASAN_OPTIONS=detect_leaks=false` as suggested [here](https://discourse.nixos.org/t/tweag-fellowship-fuzzing-nix-1/13904) prusa-slicer actually builds! Unfortunately, I get a lot of error messages at startup and lots of ASan Debug messages in the console on exit. So not really a working solution. 
Why adding this helps in building? I have no clue. It only adds the necessary compile flags for ASan:
https://github.com/prusa3d/PrusaSlicer/blob/991f2bdbd18cbc18912147d7886bb1e1e3412742/CMakeLists.txt#L258-L273 

When adding `sed -i 's|test_voronoi.cpp||g' tests/libslic3r/CMakeLists.txt` to `prePatch` to exclude the test, prusa-slicer builds and seems to be working normally.
