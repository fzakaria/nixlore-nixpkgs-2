From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.nbsmoke: 0.5.0 -> 0.6.0
Date: Fri, 17 Dec 2021 21:51:27 +0000
Message-ID: <151018.c997052168@nixpkgs.nixlore.dev>
In-Reply-To: <151018@nixpkgs.nixlore.dev>
References: <151018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151018#issuecomment-997052168
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `python38Packages.datashader` to fail for me, x86_64 nixos:

```
_____________ test_raster_quadmesh_autorange_reversed[dask.array] ______________
...
...
E           AssertionError: Left and right DataArray objects are not equal
E           
E           Differing values:
E           L
E               array([[4.086096e-316, 0.000000e+000, 0.000000e+000, 0.000000e+000,
E                       4.108589e-316, 1.976263e-323, 4.108587e-316, 1.581010e-322],
E                      [4.084929e-316, 1.976263e-323, 4.084927e-316, 1.383384e-322,
E                       4.087383e-316, 1.976263e-323, 4.087380e-316, 2.420922e-322],
E                      [4.087434e-316, 1.976263e-323, 4.087428e-316, 5.187689e-322,
E                       4.086915e-316, 1.976263e-323, 4.086912e-316, 2.519735e-322],
E                      [4.086928e-316, 1.976263e-323, 4.086924e-316, 2.914987e-322,
E                       4.104918e-316, 1.976263e-323, 0.000000e+000, 0.000000e+000]])
E           R
E               array([[8., 8., 7., 7., 6., 6., 5., 5.],
E                      [8., 8., 7., 7., 6., 6., 5., 5.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.]])

datashader/tests/test_pandas.py:104: AssertionError
```
