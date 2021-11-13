From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.distributed: add patch for CVE-2021-42343
Date: Sat, 13 Nov 2021 22:22:13 +0000
Message-ID: <145499.c968156709@nixpkgs.nixlore.dev>
In-Reply-To: <145499@nixpkgs.nixlore.dev>
References: <145499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145499#issuecomment-968156709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks the `python38Packages.datashader` package for me.
```
_____________ test_raster_quadmesh_autorange_reversed[dask.array] ______________
[gw33] linux -- Python 3.8.11 /nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/bin/python3.8

array_module = <module 'dask.array' from '/nix/store/fbaazd86yp68w6468p1x3xm9fnqv07v2-python3.8-dask-2021.03.0/lib/python3.8/site-packages/dask/array/__init__.py'>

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
array([[2.19374312e-316, 0.00000000e+000, 0.00000000e+000,
        0.00000000e+000, 2....* a        (a) float64 -4.25 -3.75 -3.25 -2.75 -2.25 -1.75 -1.25 -0.75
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
E               array([[2.193743e-316, 0.000000e+000, 0.000000e+000, 0.000000e+000,
E                       2.802124e-316, 1.976263e-323, 2.802121e-316, 1.581010e-322],
E                      [2.910289e-316, 1.976263e-323, 2.910287e-316, 1.383384e-322,
E                       2.922271e-316, 1.976263e-323, 2.922268e-316, 2.420922e-322],
E                      [2.922326e-316, 1.976263e-323, 2.922320e-316, 5.138283e-322,
E                       2.922467e-316, 1.976263e-323, 2.922464e-316, 2.914987e-322],
E                      [2.946125e-316, 1.976263e-323, 2.946122e-316, 2.519735e-322,
E                       2.936680e-316, 1.976263e-323, 0.000000e+000, 0.000000e+000]])
E           R
E               array([[8., 8., 7., 7., 6., 6., 5., 5.],
E                      [8., 8., 7., 7., 6., 6., 5., 5.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.],
E                      [4., 4., 3., 3., 2., 2., 1., 1.]])

datashader/tests/test_pandas.py:104: AssertionError
```
