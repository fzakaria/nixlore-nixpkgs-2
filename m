From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.10.2 -> 3.11.0
Date: Mon, 18 Jul 2022 18:25:19 +0000
Message-ID: <181988.c1188061186@nixpkgs.nixlore.dev>
In-Reply-To: <181988@nixpkgs.nixlore.dev>
References: <181988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181988#issuecomment-1188061186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/3l5wjhd8rygd565hlgl5bwaympkwcgdy-python3.9-pygeos-0.12.0.drv' failed with exit code 1; last 10 log lines:
  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry0]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry3]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry4]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry5]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry6]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry7]
  FAILED pygeos/tests/test_constructive.py::test_float_arg_array[offset_curve-geometry8]
  = 7 failed, 2614 passed, 22 skipped, 1 xfailed, 22 xpassed, 5 warnings in 5.63s =
```

```
builder for '/nix/store/7kg4maa70cahiyw8nr9njhd2jvr3rcr1-python3.9-Shapely-1.8.2.drv' failed with exit code 1; last 10 log lines:
      raise GeometryTypeError("Splitting a Polygon with a %s is not supported" % splitter.type)
  
  tests/test_substring.py::SubstringTestCase::test_raise_type_error
    /nix/store/m1lyy5x531vyi8sxiy3zjabddva72f5q-python3.9-Shapely-1.8.2/lib/python3.9/site-packages/shapely/ops.py:639: ShapelyDeprecationWarning: GeometryTypeError will derive from ShapelyError and not TypeError or ValueError in Shapely 2.0.
      raise GeometryTypeError("Can only calculate a substring of LineString geometries. A %s was provided." % geom.type)
  
  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_parallel_offset.py::OperationsTestCase::test_parallel_offset_linestring
  ===== 1 failed, 463 passed, 18 deselected, 2 xfailed, 27 warnings in 1.97s =====
```

Same for the python 3.10 versions of those packages
