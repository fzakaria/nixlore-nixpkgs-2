From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lapack: re-enabled
Date: Tue, 16 Nov 2021 12:59:10 +0000
Message-ID: <146231.c970248203@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231#issuecomment-970248203
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running this on my system, I ended up seeing an error in the `lapack` tests:

```console
$ nix log /nix/store/rn0hs0rrzz5wmhr551wqaar3zr0n3ggz-lapack-0.3.2.drv | grep -C 2 -i fail
Square.schurComplex.ComplexFloat: +++ OK, passed 200 tests.
Square.schurComplex.ComplexDouble: +++ OK, passed 200 tests.
Square.eigensystem.Float: *** Failed! Falsified (after 115 tests):
(Array (StorableArray.fromList (Full {fullOrder = ColumnMajor, fullExtent = Extent.square (ZeroBased {zeroBasedSize = 5})}) [-233.99774,-71.9993,-131.99873,-93.9991,-233.99774,-1087.9894,-33
9.99667,-616.99396,-439.9957,-1096.9893,1366.9867,426.99582,775.99243,549.9946,1372.9866,-2222.9783,-692.99316,-1256.9877,-891.99133,-2231.9783,686.99335,212.99792,386.99628,275.99734,689.99
335]),Match)
Square.eigensystem.Double: +++ OK, passed 200 tests.
--
BandedHermitian.multiplySolveLeft.ComplexFloat: +++ OK, passed 200 tests.
BandedHermitian.multiplySolveLeft.ComplexDouble: +++ OK, passed 200 tests.
BandedHermitian.multiplyInverseRight.Float: *** Failed! Falsified (after 31 tests):
((Array (StorableArray.fromList (BandedHermitian {bandedHermitianOffDiagonals = unary u6, bandedHermitianOrder = RowMajor, bandedHermitianSize = ZeroBased {zeroBasedSize = 5}}) [18.0,-1.0,3.
0,-1.0,11.0,0.0,0.0,30.0,-22.0,-13.0,-3.0,0.0,0.0,0.0,17.0,9.0,6.0,0.0,0.0,0.0,0.0,23.0,3.0,0.0,0.0,0.0,0.0,0.0,18.0,0.0,0.0,0.0,0.0,0.0,0.0]),Array (StorableArray.fromList (Full {fullOrder 
= ColumnMajor, fullExtent = Extent.general (ZeroBased {zeroBasedSize = 5}) (ZeroBased {zeroBasedSize = 2})}) [2.0,0.0,-3.0,0.0,-1.0,-2.0,-3.0,2.0,2.0,2.0])),Match)
BandedHermitian.multiplyInverseRight.Double: +++ OK, passed 200 tests.
--

Total: 2206
Failures: 2
Test suite lapack-test: FAIL
Test suite logged to: dist/test/lapack-0.3.2-lapack-test.log
0 of 1 test suites (0 of 1 test cases) passed.
```

@thielema Are you not seeing this failure?
