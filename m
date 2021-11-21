From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 23:42:13 +0000
Message-ID: <146765.c974921404@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974921404
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get using `clang` from Xcode 13.1.
```
$ clang --version
Apple clang version 13.0.0 (clang-1300.0.29.3)
Target: arm64-apple-darwin21.1.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
```
```
======================================================================================== short test summary info =========================================================================================
FAILED test_coold.py::test_pickle[0] - TypeError: cannot pickle 'dict' object
FAILED test_coold.py::test_pickle[1] - TypeError: cannot pickle 'dict' object
FAILED test_coold.py::test_pickle[2] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold.py::test_pickle[3] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold.py::test_pickle[4] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold.py::test_pickle[5] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold.py::test_repr - AssertionError
FAILED test_coold.py::test_str - AssertionError
FAILED test_coold.py::test_format - AssertionError
FAILED test_coold_subclass.py::test_pickle[0] - TypeError: cannot pickle 'dict' object
FAILED test_coold_subclass.py::test_pickle[1] - TypeError: cannot pickle 'dict' object
FAILED test_coold_subclass.py::test_pickle[2] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold_subclass.py::test_pickle[3] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold_subclass.py::test_pickle[4] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_coold_subclass.py::test_pickle[5] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c.py::test_pickle[0] - TypeError: cannot pickle 'dict' object
FAILED test_frozendict_c.py::test_pickle[1] - TypeError: cannot pickle 'dict' object
FAILED test_frozendict_c.py::test_pickle[2] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c.py::test_pickle[3] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c.py::test_pickle[4] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c.py::test_pickle[5] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c.py::test_repr - AssertionError
FAILED test_frozendict_c.py::test_str - AssertionError
FAILED test_frozendict_c.py::test_format - AssertionError
FAILED test_frozendict_c_subclass.py::test_pickle[0] - TypeError: cannot pickle 'dict' object
FAILED test_frozendict_c_subclass.py::test_pickle[1] - TypeError: cannot pickle 'dict' object
FAILED test_frozendict_c_subclass.py::test_pickle[2] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c_subclass.py::test_pickle[3] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c_subclass.py::test_pickle[4] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
FAILED test_frozendict_c_subclass.py::test_pickle[5] - _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
===================================================================================== 30 failed, 287 passed in 0.41s =====================================================================================
```
```
$ otool -L ./frozendict/_frozendict.cpython-38-darwin.so
./frozendict/_frozendict.cpython-38-darwin.so (architecture x86_64):
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1311.0.0)
./frozendict/_frozendict.cpython-38-darwin.so (architecture arm64):
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1311.0.0)
```
