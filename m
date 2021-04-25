From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 25 Apr 2021 21:58:09 +0000
Message-ID: <120479.rc619885099@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639750@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619885099
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    nativeBuildInputs = [ setuptools ];
> +    buildInputs = [ pybind11 ];
> +    propagatedBuildInputs = [ numpy ];
> +
> +    # Some test failed, some passed...
> +    checkInputs = [ pytestCheckHook ];
> +    doCheck = false;

Output of pytestCheckPhase:
```
============================= test session starts ==============================
platform linux -- Python 3.8.8, pytest-6.2.2, py-1.9.0, pluggy-0.13.1
rootdir: /build/source
collected 13 items

tests/test_earcut.py ......FFFFFF.                                       [100%]

=================================== FAILURES ===================================
___________________________ test_end_index_too_large ___________________________

    def test_end_index_too_large():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([5])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:77: TypeError
___________________________ test_end_index_too_small ___________________________

    def test_end_index_too_small():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([2])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:85: TypeError
______________________________ test_end_index_neg ______________________________

    def test_end_index_neg():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([-1])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:93: TypeError
__________________________ test_rings_not_increasing ___________________________

    def test_rings_not_increasing():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([3, 0, 3])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:101: TypeError
_______________________________ test_rings_same ________________________________

    def test_rings_same():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([3, 3])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:109: TypeError
________________________________ test_no_rings _________________________________

    def test_no_rings():
        verts = np.array([[0, 0], [1, 0], [1, 1]]).reshape(-1, 2)
        rings = np.array([])

>       with pytest.raises(ValueError, message="Expecting ValueError"):
E       TypeError: Unexpected keyword arguments passed to pytest.raises: message
E       Use context-manager form instead?

tests/test_earcut.py:125: TypeError
=========================== short test summary info ============================
FAILED tests/test_earcut.py::test_end_index_too_large - TypeError: Unexpected...
FAILED tests/test_earcut.py::test_end_index_too_small - TypeError: Unexpected...
FAILED tests/test_earcut.py::test_end_index_neg - TypeError: Unexpected keywo...
FAILED tests/test_earcut.py::test_rings_not_increasing - TypeError: Unexpecte...
FAILED tests/test_earcut.py::test_rings_same - TypeError: Unexpected keyword ...
FAILED tests/test_earcut.py::test_no_rings - TypeError: Unexpected keyword ar...
========================= 6 failed, 7 passed in 0.20s ==========================
```
... looks like the tests don't fit the current pytest-syntax. Could fix that through patching the tests.
