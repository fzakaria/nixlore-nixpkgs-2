From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Sun, 18 Dec 2022 05:04:35 +0000
Message-ID: <206421.rc1051529938@nixpkgs.nixlore.dev>
In-Reply-To: <206421.rc1051089530@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.rc1051089530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051529938
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
> @@ -46,6 +46,7 @@ buildPythonPackage rec {
>    ];
>  
>    pythonImportsCheck = [ "sphinx_automodapi" ];
> +  doCheck = false; # Failed to establish a new connection: [Errno -3] Temporary failure in name resolution'

```console
=========================== short test summary info ============================
FAILED sphinx_automodapi/tests/test_automodapi.py::test_am_replacer_basic - A...
FAILED sphinx_automodapi/tests/test_automodapi.py::test_am_replacer_writereprocessed[False]
FAILED sphinx_automodapi/tests/test_automodapi.py::test_am_replacer_writereprocessed[True]
FAILED sphinx_automodapi/tests/test_automodapi.py::test_am_replacer_titleandhdrs
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/abstract_classes-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/abstract_classes-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/allowed_names-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/allowed_names-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/classes_no_inherit-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/classes_no_inherit-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/classes_with_inherit-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/classes_with_inherit-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_headings-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_headings-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_noheading-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_noheading-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_nomaindocstring-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_nomaindocstring-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_simple-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/func_simple-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/inherited_members-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/inherited_members-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel_all_objects-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel_all_objects-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel_nodiagram-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/mixed_toplevel_nodiagram-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/nested-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/nested-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/non_ascii-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/non_ascii-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/source_dir-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/source_dir-True]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/variables-False]
FAILED sphinx_automodapi/tests/test_cases.py::test_run_full_case[/build/source/sphinx_automodapi/tests/cases/variables-True]
======================== 36 failed, 19 passed in 6.59s =========================
```
