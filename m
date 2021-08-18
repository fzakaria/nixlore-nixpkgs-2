From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netcdf: 4.7.4 -> 4.8.0
Date: Wed, 18 Aug 2021 13:33:49 +0000
Message-ID: <134512.c901119741@nixpkgs.nixlore.dev>
In-Reply-To: <134512@nixpkgs.nixlore.dev>
References: <134512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134512#issuecomment-901119741
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is:
```
=========================== short test summary info ============================
FAILED datashader/tests/test_quadmesh.py::test_raster_quadmesh_autorange_reversed[dask.array]
====== 1 failed, 409 passed, 36 skipped, 105 warnings in 71.16s (0:01:11) ======
builder for '/nix/store/ad5rfbz3g0nd2mvjgd6d1b84yxbqp626-python3.8-datashader-0.13.0.drv' failed with exit code 1
```
with details:
```
============================= test session starts ==============================
platform linux -- Python 3.8.11, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /build/datashader-0.13.0
plugins: xdist-2.3.0, forked-1.3.0, nbsmoke-0.5.0
gw0 [444] / gw1 [444] / gw2 [444] / gw3 [444] / gw4 [444] / gw5 [444] / gw6 [444] / gw7 [444] / gw8 [444] / gw9 [444] / gw10 [444] / gw11 [444] / gw12 [444] / gw13 [444] / gw14 [444] / gw15 [444] / gw16 [444] / gw17 [444] / gw18 [444] / gw19 [444] / gw20 [444] / gw21 [444] / gw22 [444] / gw23 [444] / gw24 [444] / gw25 [444] / gw26 [444] / gw27 [444] / gw28 [444] / gw29 [444] / gw30 [444] / gw31 [444] / gw32 [444] / gw33 [444] / gw34 [444] / gw35 [444] / gw36 [444] / gw37 [444] / gw38 [444] / gw39 [444] / gw40 [444] / gw41 [444] / gw42 [444] / gw43 [444] / gw44 [444] / gw45 [444] / gw46 [444] / gw47 [444]m
.........s.....................................................ss....... [ 16%]
...............s..s...s..............ssssssssssss....s.s................ [ 32%]
............ssssssssss....s.......................s......s.............. [ 48%]
....................F................................................... [ 64%]
........................................................................ [ 81%]
..............................s......................................... [ 97%]
............                                                             [100%]
=================================== FAILURES ===================================
_____________ test_raster_quadmesh_autorange_reversed[dask.array] ______________
[gw15] linux -- Python 3.8.11 /nix/store/mq6bfr9m4vq0phc15abpaf9xxzgffc8x-python3-3.8.11/bin/python3.8

array_module = <module 'dask.array' from '/nix/store/sgbbg5cnj4bmpgzmw76ad9va3rs6s9iw-python3.8-dask-2021.06.2/lib/python3.8/site-packages/dask/array/__init__.py'>

    @pytest.mark.parametrize('array_module', array_modules)
    def test_raster_quadmesh_autorange_reversed(array_module):
        c = ds.Canvas(plot_width=8, plot_height=4)
        da = xr.DataArray(
            array_module.array(
                [[1, 2, 3, 4],
                 [5, 6, 7, 8]]
            ),
            coords=[('b', [-1, -2]),
                    ('a', [-1, -2, -3, -4])],
            name='Z')
    
        y_coords = np.linspace(-2.25, -0.75, 4)
        x_coords = np.linspace(-4.25, -0.75, 8)
        out = xr.DataArray(array_module.array(
            [[8., 8., 7., 7., 6., 6., 5., 5.],
             [8., 8., 7., 7., 6., 6., 5., 5.],
             [4., 4., 3., 3., 2., 2., 1., 1.],
             [4., 4., 3., 3., 2., 2., 1., 1.]],
            dtype='f8'),
            coords=[('b', y_coords),
                    ('a', x_coords)]
        )
    
        res = c.quadmesh(da, x='a', y='b', agg=ds.sum('Z'))
>       assert_eq_xr(res, out)

datashader/tests/test_quadmesh.py:213: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

agg = <xarray.DataArray (b: 4, a: 8)>
array([[3.11779227e-316, 0.00000000e+000, 0.00000000e+000,
        0.00000000e+000, 3....* a        (a) float64 -4.25 -3.75 -3.25 -2.75 -2.25 -1.75 -1.25 -0.75
  * b        (b) float64 -2.25 -1.75 -1.25 -0.75
b = <xarray.DataArray 'array-9c1c69efb2f94e71e88c3025373a3534' (b: 4, a: 8)>
dask.array<array, shape=(4, 8), dtype=float64...* b        (b) float64 -2.25 -1.75 -1.25 -0.75
  * a        (a) float64 -4.25 -3.75 -3.25 -2.75 -2.25 -1.75 -1.25 -0.75
close = False

    def assert_eq_xr(agg, b, close=False):
        """Assert that two xarray DataArrays are equal, handling the possibility
        that the two DataArrays may be backed by ndarrays of different types"""
        if cupy:
            if isinstance(agg.data, cupy.ndarray):
                agg = xr.DataArray(
                    cupy.asnumpy(agg.data), coords=agg.coords, dims=agg.dims
                )
            if isinstance(b.data, cupy.ndarray):
                b = xr.DataArray(
                    cupy.asnumpy(b.data), coords=b.coords, dims=b.dims
                )
        if close:
            xr.testing.assert_allclose(agg, b)
        else:
>           xr.testing.assert_equal(agg, b)
E           AssertionError: Left and right DataArray objects are not equal
E           
E           Differing values:
E           L
E               array([[3.117792e-316, 0.000000e+000, 0.000000e+000, 0.000000e+000,
E                       3.116144e-316, 1.976263e-323, 3.116142e-316, 1.581010e-322],
E                      [3.053185e-316, 1.976263e-323, 3.053183e-316, 1.383384e-322,
E                       3.044877e-316, 1.976263e-323, 3.044874e-316, 2.420922e-322],
E                      [3.122500e-316, 1.976263e-323, 3.122494e-316, 5.187689e-322,
E                       3.122641e-316, 1.976263e-323, 3.122637e-316, 2.914987e-322],
E                      [2.940177e-316, 1.976263e-323, 2.940174e-316, 2.519735e-322,
E                       3.123467e-316, 1.976263e-323, 0.000000e+000, 0.000000e+000]])
E           R
E               array([[8., 8., 7., 7., 6., 6., 5., 5.],
E                      [8., 8., 7., 7., 6., 6., 5., 5.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.]])

datashader/tests/test_pandas.py:104: AssertionError
```
Those values are very off.

I have reported it upstream: https://github.com/holoviz/datashader/issues/1017

Thus I will merge this update.
