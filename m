From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2022-12-29
Date: Sun, 08 Jan 2023 20:00:14 +0000
Message-ID: <208232.c1374914986@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232#issuecomment-1374914986
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says a80621064228f8a822b5bf7bea41054b9dee68dd `python3Packages.fonttools: 4.34.4 -> 4.38.0` broke `python3Packages.afdko` in `staging-next` and `staging` as:
```
$ nix build --no-link -f. -L python3Packages.afdko
...
python3.10-afdko> tests/buildcff2vf_test.py .F........                                     [  0%]
...
python3.10-afdko> =================================== FAILURES ===================================
python3.10-afdko> ______________________________ test_sparse_cjk_vf ______________________________
python3.10-afdko>     def test_sparse_cjk_vf():
python3.10-afdko>         # subset fonts to lists in 'SHSansJPVFTest.subset.txt'
python3.10-afdko>         # Check compatibility. Issue is in cid00089.
python3.10-afdko>         # keep PostScript names
python3.10-afdko>         input_dir = get_input_path('CJKSparseVar')
python3.10-afdko>         temp_dir = get_temp_dir_path('CJKSparseVar')
python3.10-afdko>         copytree(input_dir, temp_dir)
python3.10-afdko>         ds_path = os.path.join(temp_dir, 'SHSansJPVFTest.designspace')
python3.10-afdko>         subset_path = os.path.join(temp_dir, 'SHSansJPVFTest.subset.txt')
python3.10-afdko>         runner(CMD + ['-o', 'd', f'_{ds_path}', 'i', f'_{subset_path}', 'c', 'k'])
python3.10-afdko>         actual_path = os.path.join(temp_dir, 'SHSansJPVFTest.otf')
python3.10-afdko>         actual_ttx = generate_ttx_dump(actual_path,
python3.10-afdko>                                        ['CFF2', 'HVAR', 'avar', 'fvar'])
python3.10-afdko>         expected_ttx = get_expected_path('SHSansJPVFTest.ttx')
python3.10-afdko> >       assert differ([expected_ttx, actual_ttx, '-s', '<ttFont sfntVersion'])
python3.10-afdko> E       AssertionError: assert False
python3.10-afdko> E        +  where False = differ(['/build/afdko-3.9.0/tests/buildcff2vf_data/expected_output/SHSansJPVFTest.ttx', '/build/tmp2s2prze7', '-s', '<ttFont sfntVersion'])
python3.10-afdko> tests/buildcff2vf_test.py:63: AssertionError
python3.10-afdko> ----------------------------- Captured stdout call -----------------------------
python3.10-afdko> --- /build/afdko-3.9.0/tests/buildcff2vf_data/expected_output/SHSansJPVFTest.ttx
python3.10-afdko> +++ /build/tmp2s2prze7
python3.10-afdko> @@ -9,3 +9,3 @@
python3.10-afdko>        <FontMatrix value="0.001 0 0 0.001 0 0"/>
python3.10-afdko> -      <FDSelect format="3"/>
python3.10-afdko> +      <FDSelect format="0"/>
...
python3.10-afdko> =========================== short test summary info ============================
python3.10-afdko> FAILED tests/buildcff2vf_test.py::test_sparse_cjk_vf - AssertionError: assert False
python3.10-afdko> = 1 failed, 1215 passed, 4 skipped, 99 deselected, 8 xfailed in 120.59s (0:02:00) =
```
