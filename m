From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clifford: fix tests
Date: Mon, 21 Sep 2020 20:00:42 +0000
Message-ID: <98404.c696340473@nixpkgs.nixlore.dev>
In-Reply-To: <98404@nixpkgs.nixlore.dev>
References: <98404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98404#issuecomment-696340473
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python 3.7 version fails for me too on linux x86_64:
```
============================= test session starts ==============================
platform linux -- Python 3.7.9, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
benchmark: 3.2.2 (defaults: timer=time.perf_counter disable_gc=False min_rounds=5 min_time=0.000005 max_time=1.0 calibration_precision=10 warmup=False warmup_iterations=100000)
rootdir: /build/clifford-1.3.1, inifile: setup.cfg
plugins: benchmark-3.2.2
collected 432 items / 47 deselected / 385 selected

clifford/test/test_algebra_initialisation.py sssssss                     [  1%]
clifford/test/test_aliases.py .........                                  [  4%]
clifford/test/test_bit_helpers.py ..                                     [  4%]
clifford/test/test_cga.py .......x.......xx....xxx.xx.                   [ 11%]
clifford/test/test_clifford.py ......................................... [ 22%]
.........................................                                [ 33%]
clifford/test/test_degenerate.py ....                                    [ 34%]
clifford/test/test_dg3c.py ..........                                    [ 36%]
clifford/test/test_dpga.py .......                                       [ 38%]
clifford/test/test_g3c_CUDA.py ssssssssssssss                            [ 42%]
clifford/test/test_g3c_tools.py .....F.................................. [ 52%]
...............................x............ssss                         [ 65%]
clifford/test/test_io.py .                                               [ 65%]
clifford/test/test_layout.py ......                                      [ 67%]
clifford/test/test_layout_helpers.py .............                       [ 70%]
clifford/test/test_parser.py .........                                   [ 72%]
clifford/test/test_tools.py ssss........                                 [ 75%]
clifford/test/test_tools_classify.py ................................... [ 84%]
...................................................                      [ 98%]
clifford/test/test_transformations.py .......                            [100%]

=================================== FAILURES ===================================
_____________ TestGeneralLogarithm.test_general_logarithm_rotation _____________

self = <clifford.test.test_g3c_tools.TestGeneralLogarithm object at 0x7fffd5841550>

    def test_general_logarithm_rotation(self):
        # Check we can reverse rotations
        for i in range(50):
            R = random_rotation_rotor()
            biv_2 = general_logarithm(R)
            biv_3 = ga_log(R)
>           assert_allclose(biv_2.value, biv_3.value)
E           AssertionError: 
E           Not equal to tolerance rtol=0.0001, atol=1e-06
E           
E           Mismatched elements: 3 / 32 (9.38%)
E           Max absolute difference: 1.18097551
E           Max relative difference: 0.99991057
E            x: array([-0.000000e+00, -0.000000e+00, -0.000000e+00, -0.000000e+00,
E                  -0.000000e+00, -0.000000e+00, -1.056186e-04, -7.419946e-05,
E                  -0.000000e+00, -0.000000e+00,  5.538197e-05, -0.000000e+00,...
E            y: array([ 0.      ,  0.      ,  0.      ,  0.      ,  0.      ,  0.      ,
E                  -1.181081, -0.829737,  0.      ,  0.      ,  0.61931 ,  0.      ,
E                   0.      ,  0.      ,  0.      ,  0.      ,  0.      ,  0.      ,...

clifford/test/test_g3c_tools.py:101: AssertionError
=============================== warnings summary ===============================
clifford/test/test_cga.py::test_from_points_construction[flat]
  /build/clifford-1.3.1/clifford/_multivector.py:262: RuntimeWarning: divide by zero encountered in true_divide
    newValue = self.value / other

clifford/test/test_cga.py::test_from_points_construction[flat]
clifford/test/test_clifford.py::TestBasicConformal41::test_categorization
  /build/clifford-1.3.1/clifford/_multivector.py:262: RuntimeWarning: invalid value encountered in true_divide
    newValue = self.value / other

clifford/test/test_cga.py::test_from_points_construction[flat]
  /build/clifford-1.3.1/clifford/_multivector.py:552: RuntimeWarning: invalid value encountered in subtract
    if (np.absolute(self.value - other.value) < _settings._eps).all():

clifford/test/test_io.py::TestParseMultivector::test_parse_multivector
  /build/clifford-1.3.1/clifford/test/test_io.py:16: UserWarning: Parentheses are not parsed, behavior may be surprising
    B = layout.parse_multivector(str(A))

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED clifford/test/test_g3c_tools.py::TestGeneralLogarithm::test_general_logarithm_rotation
= 1 failed, 346 passed, 29 skipped, 47 deselected, 9 xfailed, 5 warnings in 344.41s (0:05:44) =
```
