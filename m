From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pandas: disable failing test
Date: Thu, 26 Aug 2021 20:25:53 +0000
Message-ID: <135814.c906719340@nixpkgs.nixlore.dev>
In-Reply-To: <135814@nixpkgs.nixlore.dev>
References: <135814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135814#issuecomment-906719340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
____ TestDatetime64SeriesComparison.test_comparison_invalid[None-DataFrame] ____
...
core/computation/expressions.py:120:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

op = <built-in function lt>, op_str = '<'
a = array([[0],
       [1],
       [2],
       [3],
       [4]])
b = array([['2001-01-01T00:00:00.000000000'],
       ['2001-01-02T00:00:00.000000000'],
       ['2001-01-03T00:00:00.000000000'],
       ['2001-01-04T00:00:00.000000000'],
       ['2001-01-05T00:00:00.000000000']], dtype='datetime64[ns]')

    def _evaluate_standard(op, op_str, a, b):
        """
        Standard evaluation.
        """
        if _TEST_MODE:
            _store_test_result(False)
        with np.errstate(all="ignore"):
>           return op(a, b)
E           TypeError: The DType <class 'numpy.dtype[int64]'> could not be promoted by <class 'numpy.dtype[datetime64]'>. This means that no common DType exists for the given inputs. For examp
le they cannot be stored in a single array unless the dtype is `object`. The full list of DTypes is: (<class 'numpy.dtype[int64]'>, <class 'numpy.dtype[datetime64]'>)

core/computation/expressions.py:69: TypeError
...
tests/arithmetic/test_datetime64.py:220:                                                                                                                                              [665/8168]
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

left =    0  ...  4
0  0  ...  4
...
            ]
        )
        with pytest.raises(TypeError, match=msg):
>           left < right
E           AssertionError: Regex pattern "Invalid comparison between|Cannot compare type|not supported between|invalid type promotion|The DTypes <class 'numpy.dtype\\[datetime64\\]'> and <cla
ss 'numpy.dtype\\[int64\\]'> do not have a common DType. For example they cannot be stored in a single array unless the dtype is `object`." does not match "The DType <class 'numpy.dtype[int64]
'> could not be promoted by <class 'numpy.dtype[datetime64]'>. This means that no common DType exists for the given inputs. For example they cannot be stored in a single array unless the dtype
 is `object`. The full list of DTypes is: (<class 'numpy.dtype[int64]'>, <class 'numpy.dtype[datetime64]'>)".

tests/arithmetic/common.py:97: AssertionError
_________________ TestFrameComparisons.test_comparison_invalid _________________

df =    a      dates
....
            _store_test_result(False)
        with np.errstate(all="ignore"):
>           return op(a, b)
E           TypeError: The DType <class 'numpy.dtype[int64]'> could not be promoted by <class 'numpy.dtype[datetime64]'>. This means that no common DType exists for the given inputs. For examp
le they cannot be stored in a single array unless the dtype is `object`. The full list of DTypes is: (<class 'numpy.dtype[int64]'>, <class 'numpy.dtype[datetime64]'>)

core/computation/expressions.py:69: TypeError

During handling of the above exception, another exception occurred:
....
            ]
            msg = "|".join(msgs)
            with pytest.raises(TypeError, match=msg):
>               x >= y
E               AssertionError: Regex pattern "Invalid comparison between dtype=datetime64\\[ns\\] and ndarray|invalid type promotion|The DTypes <class 'numpy.dtype\\[.*\\]'> and <class 'numpy
.dtype\\[.*\\]'> do not have a common DType." does not match "The DType <class 'numpy.dtype[int64]'> could not be promoted by <class 'numpy.dtype[datetime64]'>. This means that no common DType
 exists for the given inputs. For example they cannot be stored in a single array unless the dtype is `object`. The full list of DTypes is: (<class 'numpy.dtype[int64]'>, <class 'numpy.dtype[d
atetime64]'>)".

tests/frame/test_arithmetic.py:90: AssertionError
=============================== warnings summary ===============================
tests/io/parser/test_c_parser_only.py::test_buffer_rd_bytes[c_high]
tests/io/parser/test_c_parser_only.py::test_buffer_rd_bytes[c_low]
  /nix/store/140bfbry3vb4s8vxjkjis3rjx1551r7p-python3.9-pandas-1.2.4/lib/python3.9/site-packages/pandas/io/common.py:558: RuntimeWarning: compression has no effect when passing a non-binary ob
ject as input.
    ioargs = _get_filepath_or_buffer(

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/arithmetic/test_datetime64.py::TestDatetime64SeriesComparison::test_comparison_invalid[None-DataFrame]
FAILED tests/frame/test_arithmetic.py::TestFrameComparisons::test_comparison_invalid
= 2 failed, 115460 passed, 4254 skipped, 35899 deselected, 546 xfailed, 43 xpassed, 2 warnings in 722.27s (0:12:02) =
error: build of '/nix/store/pvasx4waxslrjbp0rczxg1j4nvbdz7r2-python3.9-pandas-1.2.4.drv' on 'ssh-ng://sauron.r' failed: error: builder for '/nix/store/pvasx4waxslrjbp0rczxg1j4nvbdz7r2-python3.
9-pandas-1.2.4.drv' failed with exit code 1;
```
