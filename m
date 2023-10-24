From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: 7.1.1-19 -> 7.1.1-20
Date: Tue, 24 Oct 2023 11:31:28 +0000
Message-ID: <260245.c1777028726@nixpkgs.nixlore.dev>
In-Reply-To: <260245@nixpkgs.nixlore.dev>
References: <260245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260245#issuecomment-1777028726
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just stop caring about the Perl package? It seems to break with every update.

Although some tests are failing - I'm not sure that perlPackages.ImageMagick is broken.

I'd be interested in looking at why the tests are failing though.

```
t/blob.t .......... Failed 1/1 subtests 
t/composite.t ..... Failed 2/18 subtests 
t/filter.t ........ Failed 5/58 subtests 
t/getattribute.t .. 1/25 Readimage: Exception 700: time limit exceeded `input.miff' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 938.
t/getattribute.t .. Failed 1/25 subtests 
t/montage.t ....... Readimage: Exception 700: time limit exceeded `#000000' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 997.
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
t/montage.t ....... 1/19 Readimage: Exception 700: time limit exceeded `#00FF00' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 997.
Readimage: Exception 700: time limit exceeded `#800000' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 997.
Readimage: Exception 700: time limit exceeded `#008080' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 997.
Readimage: Exception 700: time limit exceeded `#008080' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 997.
t/montage.t ....... Failed 11/19 subtests 
t/ping.t .......... Failed 1/2 subtests 
t/read.t .......... 1/47 Readimage (input.avs): Exception 700: time limit exceeded `input.avs' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 317.
Readimage (input_rgb_lsb_08bit.mat): Exception 700: time limit exceeded `input_rgb_lsb_08bit.mat' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 317.
Readimage (reference/read/input_tga.miff): Exception 700: time limit exceeded `reference/read/input_tga.miff' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 334.
t/read.t .......... Failed 3/47 subtests 
t/setattribute.t .. 1/71 Readimage: Exception 700: time limit exceeded `input.miff' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 893.
SetImage: Exception 700: time limit exceeded `input.miff' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 898.
Readimage: Exception 700: time limit exceeded `input.miff' @ fatal/cache.c/GetImagePixelCache/1707 at t/subroutines.pl line 893.
t/setattribute.t .. Failed 1/71 subtests 
t/write.t ......... Failed 6/32 subtests 

Test Summary Report
-------------------
t/blob.t        (Wstat: 0 Tests: 1 Failed: 1)
  Failed test:  1
t/composite.t   (Wstat: 0 Tests: 18 Failed: 2)
  Failed tests:  1, 10
t/filter.t      (Wstat: 0 Tests: 58 Failed: 5)
  Failed tests:  1, 17, 32, 38, 54
t/getattribute.t (Wstat: 0 Tests: 25 Failed: 1)
  Failed test:  1
t/montage.t     (Wstat: 0 Tests: 19 Failed: 11)
  Failed tests:  1, 3, 5, 7, 9, 11-13, 15-16, 18
t/ping.t        (Wstat: 0 Tests: 2 Failed: 1)
  Failed test:  1
t/read.t        (Wstat: 0 Tests: 47 Failed: 3)
  Failed tests:  1, 14, 35
t/setattribute.t (Wstat: 0 Tests: 71 Failed: 1)
  Failed test:  40
t/write.t       (Wstat: 0 Tests: 32 Failed: 6)
  Failed tests:  1, 11, 16, 21, 26, 30
Files=9, Tests=273,  2 wallclock secs ( 0.05 usr  0.03 sys +  2.32 cusr  0.93 csys =  3.33 CPU)
Result: FAIL

```
