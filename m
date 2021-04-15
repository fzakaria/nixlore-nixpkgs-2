From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tts: 0.0.9 -> 0.0.11
Date: Thu, 15 Apr 2021 02:00:42 +0000
Message-ID: <119501.c819973823@nixpkgs.nixlore.dev>
In-Reply-To: <119501@nixpkgs.nixlore.dev>
References: <119501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119501#issuecomment-819973823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pypinyin packages test is not happy about the import path, an issue I don't want to debug right now.
```
============================= test session starts ==============================
platform linux -- Python 3.8.8, pytest-6.2.2, py-1.9.0, pluggy-0.13.1 -- /nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin/python3.8
cachedir: .pytest_cache
rootdir: /build/source, configfile: pytest.ini
collected 825 items / 27 errors / 798 selected

==================================== ERRORS ====================================
____________________ ERROR collecting tidy_phrases_dict.py _____________________
tidy_phrases_dict.py:6: in <module>
    with open('./pypinyin/phrases_dict_large.py') as fp:
E   FileNotFoundError: [Errno 2] No such file or directory: './pypinyin/phrases_dict_large.py'
        __builtins__ = <builtins>
        __cached__ = '/build/source/__pycache__/tidy_phrases_dict.cpython-38.pyc'
        __doc__    = None
        __file__   = '/build/source/tidy_phrases_dict.py'
        __loader__ = <_frozen_importlib_external.SourceFileLoader object at 0x7ffff60c9130>
        __name__   = 'tidy_phrases_dict'
        __package__ = ''
        __spec__   = ModuleSpec(name='tidy_phrases_dict', loader=<_frozen_importlib_external.SourceFileLoader object at 0x7ffff60c9130>, origin='/build/source/tidy_phrases_dict.py')
        env        = {'__builtins__': {'ArithmeticError': <class 'ArithmeticError'>, 'AssertionError': <class 'AssertionError'>, 'Attribute...13313: 'tiàn', 13316: 'kuà', ...}, 'unicode_literals': _Feature((2, 6, 0, 'alpha', 2), (3, 0, 0, 'alpha', 0), 2097152)}
        fp         = <_io.TextIOWrapper name='./pypinyin/pinyin_dict.py' mode='r' encoding='UTF-8'>
____________________ ERROR collecting pypinyin/__main__.py _____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003174096345901489
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.__main__', '/build/source/build/lib/pypinyin/__main__.py', PosixPath('/build/source/pypinyin/__main__.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff1674f70>
        precise_start = 8633455.49807145
        precise_stop = 8633455.49838886
        reraise    = None
        result     = None
        start      = 1618451838.6919334
        stop       = 1618451838.6922522
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule __main__.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule __main__.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.__main__', '/build/source/build/lib/pypinyin/__main__.py', PosixPath('/build/source/pypinyin/__main__.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.__main__' from '/build/source/build/lib/pypinyin/__main__.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/__main__.py'
        module_name = 'pypinyin.__main__'
        names      = ['pypinyin', '__main__']
        p          = local('/build/source/pypinyin/__main__.py')
        path       = PosixPath('/build/source/pypinyin/__main__.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_____________________ ERROR collecting pypinyin/compat.py ______________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00031706131994724274
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.compat', '/build/source/build/lib/pypinyin/compat.py', PosixPath('/build/source/pypinyin/compat.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff5363ca0>
        precise_start = 8633455.549030252
        precise_stop = 8633455.549347313
        reraise    = None
        result     = None
        start      = 1618451838.7428923
        stop       = 1618451838.7432106
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule compat.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule compat.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.compat', '/build/source/build/lib/pypinyin/compat.py', PosixPath('/build/source/pypinyin/compat.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.compat' from '/build/source/build/lib/pypinyin/compat.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/compat.py'
        module_name = 'pypinyin.compat'
        names      = ['pypinyin', 'compat']
        p          = local('/build/source/pypinyin/compat.py')
        path       = PosixPath('/build/source/pypinyin/compat.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
____________________ ERROR collecting pypinyin/constants.py ____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003166794776916504
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.constants', '/build/source/build/lib/pypinyin/constants.py', PosixPath('/build/source/pypinyin/constants.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f2ca0>
        precise_start = 8633455.590659065
        precise_stop = 8633455.590975745
        reraise    = None
        result     = None
        start      = 1618451838.7845209
        stop       = 1618451838.784839
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule constants.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule constants.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.constants', '/build/source/build/lib/pypinyin/constants.py', PosixPath('/build/source/pypinyin/constants.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.constants' from '/build/source/build/lib/pypinyin/constants.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/constants.py'
        module_name = 'pypinyin.constants'
        names      = ['pypinyin', 'constants']
        p          = local('/build/source/pypinyin/constants.py')
        path       = PosixPath('/build/source/pypinyin/constants.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
____________________ ERROR collecting pypinyin/converter.py ____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.000325055792927742
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.converter', '/build/source/build/lib/pypinyin/converter.py', PosixPath('/build/source/pypinyin/converter.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533d940>
        precise_start = 8633455.63298387
        precise_stop = 8633455.633308927
        reraise    = None
        result     = None
        start      = 1618451838.826846
        stop       = 1618451838.827172
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule converter.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule converter.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.converter', '/build/source/build/lib/pypinyin/converter.py', PosixPath('/build/source/pypinyin/converter.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.converter' from '/build/source/build/lib/pypinyin/converter.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/converter.py'
        module_name = 'pypinyin.converter'
        names      = ['pypinyin', 'converter']
        p          = local('/build/source/pypinyin/converter.py')
        path       = PosixPath('/build/source/pypinyin/converter.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
______________________ ERROR collecting pypinyin/core.py _______________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00040299631655216217
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.core', '/build/source/build/lib/pypinyin/core.py', PosixPath('/build/source/pypinyin/core.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff683c8b0>
        precise_start = 8633455.714041326
        precise_stop = 8633455.714444323
        reraise    = None
        result     = None
        start      = 1618451838.907903
        stop       = 1618451838.9083076
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule core.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule core.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.core', '/build/source/build/lib/pypinyin/core.py', PosixPath('/build/source/pypinyin/core.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.core' from '/build/source/build/lib/pypinyin/core.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/core.py'
        module_name = 'pypinyin.core'
        names      = ['pypinyin', 'core']
        p          = local('/build/source/pypinyin/core.py')
        path       = PosixPath('/build/source/pypinyin/core.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_________________ ERROR collecting pypinyin/phonetic_symbol.py _________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00031722523272037506
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.phonetic_symbol', '/build/source/build/lib/pypinyin/phonetic_symbol.py', PosixPath('/build/source/pypinyin/phonetic_symbol.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff1674f70>
        precise_start = 8633455.75639877
        precise_stop = 8633455.756715994
        reraise    = None
        result     = None
        start      = 1618451838.9502606
        stop       = 1618451838.9505792
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule phonetic_symbol.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule phonetic_symbol.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.phonetic_symbol', '/build/source/build/lib/pypinyin/phonetic_symbol.py', PosixPath('/build/source/pypinyin/phonetic_symbol.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.phonetic_symbol' from '/build/source/build/lib/pypinyin/phonetic_symbol.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/phonetic_symbol.py'
        module_name = 'pypinyin.phonetic_symbol'
        names      = ['pypinyin', 'phonetic_symbol']
        p          = local('/build/source/pypinyin/phonetic_symbol.py')
        path       = PosixPath('/build/source/pypinyin/phonetic_symbol.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/phrases_dict.py ___________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00034166499972343445
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.phrases_dict', '/build/source/build/lib/pypinyin/phrases_dict.py', PosixPath('/build/source/pypinyin/phrases_dict.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff5363ca0>
        precise_start = 8633455.797974233
        precise_stop = 8633455.798315898
        reraise    = None
        result     = None
        start      = 1618451838.991836
        stop       = 1618451838.9921792
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule phrases_dict.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule phrases_dict.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.phrases_dict', '/build/source/build/lib/pypinyin/phrases_dict.py', PosixPath('/build/source/pypinyin/phrases_dict.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.phrases_dict' from '/build/source/build/lib/pypinyin/phrases_dict.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/phrases_dict.py'
        module_name = 'pypinyin.phrases_dict'
        names      = ['pypinyin', 'phrases_dict']
        p          = local('/build/source/pypinyin/phrases_dict.py')
        path       = PosixPath('/build/source/pypinyin/phrases_dict.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
___________________ ERROR collecting pypinyin/pinyin_dict.py ___________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003353338688611984
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.pinyin_dict', '/build/source/build/lib/pypinyin/pinyin_dict.py', PosixPath('/build/source/pypinyin/pinyin_dict.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f2790>
        precise_start = 8633455.83993449
        precise_stop = 8633455.840269824
        reraise    = None
        result     = None
        start      = 1618451839.0337963
        stop       = 1618451839.034133
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule pinyin_dict.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule pinyin_dict.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.pinyin_dict', '/build/source/build/lib/pypinyin/pinyin_dict.py', PosixPath('/build/source/pypinyin/pinyin_dict.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.pinyin_dict' from '/build/source/build/lib/pypinyin/pinyin_dict.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/pinyin_dict.py'
        module_name = 'pypinyin.pinyin_dict'
        names      = ['pypinyin', 'pinyin_dict']
        p          = local('/build/source/pypinyin/pinyin_dict.py')
        path       = PosixPath('/build/source/pypinyin/pinyin_dict.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_____________________ ERROR collecting pypinyin/runner.py ______________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00032636895775794983
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.runner', '/build/source/build/lib/pypinyin/runner.py', PosixPath('/build/source/pypinyin/runner.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff16f1430>
        precise_start = 8633455.881963886
        precise_stop = 8633455.882290255
        reraise    = None
        result     = None
        start      = 1618451839.0758255
        stop       = 1618451839.0761533
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule runner.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule runner.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.runner', '/build/source/build/lib/pypinyin/runner.py', PosixPath('/build/source/pypinyin/runner.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.runner' from '/build/source/build/lib/pypinyin/runner.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/runner.py'
        module_name = 'pypinyin.runner'
        names      = ['pypinyin', 'runner']
        p          = local('/build/source/pypinyin/runner.py')
        path       = PosixPath('/build/source/pypinyin/runner.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
____________________ ERROR collecting pypinyin/standard.py _____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003204960376024246
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.standard', '/build/source/build/lib/pypinyin/standard.py', PosixPath('/build/source/pypinyin/standard.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533d9d0>
        precise_start = 8633455.923478933
        precise_stop = 8633455.92379943
        reraise    = None
        result     = None
        start      = 1618451839.117341
        stop       = 1618451839.1176627
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule standard.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule standard.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.standard', '/build/source/build/lib/pypinyin/standard.py', PosixPath('/build/source/pypinyin/standard.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.standard' from '/build/source/build/lib/pypinyin/standard.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/standard.py'
        module_name = 'pypinyin.standard'
        names      = ['pypinyin', 'standard']
        p          = local('/build/source/pypinyin/standard.py')
        path       = PosixPath('/build/source/pypinyin/standard.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
______________________ ERROR collecting pypinyin/utils.py ______________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00032046064734458923
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.utils', '/build/source/build/lib/pypinyin/utils.py', PosixPath('/build/source/pypinyin/utils.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533d430>
        precise_start = 8633455.96550339
        precise_stop = 8633455.965823852
        reraise    = None
        result     = None
        start      = 1618451839.1593654
        stop       = 1618451839.1596868
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule utils.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule utils.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.utils', '/build/source/build/lib/pypinyin/utils.py', PosixPath('/build/source/pypinyin/utils.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.utils' from '/build/source/build/lib/pypinyin/utils.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/utils.py'
        module_name = 'pypinyin.utils'
        names      = ['pypinyin', 'utils']
        p          = local('/build/source/pypinyin/utils.py')
        path       = PosixPath('/build/source/pypinyin/utils.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_______________ ERROR collecting pypinyin/contrib/_tone_rule.py ________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003562457859516144
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.contrib._tone_rule', '/build/source/build/lib/pypinyin/contrib/_tone_rule.py', PosixPath('/build/source/pypinyin/contrib/_tone_rule.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff1674f70>
        precise_start = 8633456.04771448
        precise_stop = 8633456.048070725
        reraise    = None
        result     = None
        start      = 1618451839.2415764
        stop       = 1618451839.2419338
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule _tone_rule.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule _tone_rule.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.contrib._tone_rule', '/build/source/build/lib/pypinyin/contrib/_tone_rule.py', PosixPath('/build/source/pypinyin/contrib/_tone_rule.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.contrib._tone_rule' from '/build/source/build/lib/pypinyin/contrib/_tone_rule.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/contrib/_tone_rule.py'
        module_name = 'pypinyin.contrib._tone_rule'
        names      = ['pypinyin', 'contrib', '_tone_rule']
        p          = local('/build/source/pypinyin/contrib/_tone_rule.py')
        path       = PosixPath('/build/source/pypinyin/contrib/_tone_rule.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/contrib/mmseg.py __________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003575757145881653
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.contrib.mmseg', '/build/source/build/lib/pypinyin/contrib/mmseg.py', PosixPath('/build/source/pypinyin/contrib/mmseg.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff683c8b0>
        precise_start = 8633456.089702196
        precise_stop = 8633456.090059772
        reraise    = None
        result     = None
        start      = 1618451839.2835643
        stop       = 1618451839.283923
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule mmseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule mmseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.contrib.mmseg', '/build/source/build/lib/pypinyin/contrib/mmseg.py', PosixPath('/build/source/pypinyin/contrib/mmseg.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.contrib.mmseg' from '/build/source/build/lib/pypinyin/contrib/mmseg.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/contrib/mmseg.py'
        module_name = 'pypinyin.contrib.mmseg'
        names      = ['pypinyin', 'contrib', 'mmseg']
        p          = local('/build/source/pypinyin/contrib/mmseg.py')
        path       = PosixPath('/build/source/pypinyin/contrib/mmseg.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
______________ ERROR collecting pypinyin/contrib/neutral_tone.py _______________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003683362156152725
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.contrib.neutral_tone', '/build/source/build/lib/pypinyin/contrib/neutral_tone.py', PosixPath('/build/source/pypinyin/contrib/neutral_tone.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f5790>
        precise_start = 8633456.131801061
        precise_stop = 8633456.132169398
        reraise    = None
        result     = None
        start      = 1618451839.325663
        stop       = 1618451839.3260326
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule neutral_tone.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule neutral_tone.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.contrib.neutral_tone', '/build/source/build/lib/pypinyin/contrib/neutral_tone.py', PosixPath('/build/source/pypinyin/contrib/neutral_tone.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.contrib.neutral_tone' from '/build/source/build/lib/pypinyin/contrib/neutral_tone.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/contrib/neutral_tone.py'
        module_name = 'pypinyin.contrib.neutral_tone'
        names      = ['pypinyin', 'contrib', 'neutral_tone']
        p          = local('/build/source/pypinyin/contrib/neutral_tone.py')
        path       = PosixPath('/build/source/pypinyin/contrib/neutral_tone.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
______________ ERROR collecting pypinyin/contrib/tone_convert.py _______________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003541223704814911
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.contrib.tone_convert', '/build/source/build/lib/pypinyin/contrib/tone_convert.py', PosixPath('/build/source/pypinyin/contrib/tone_convert.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f2790>
        precise_start = 8633456.173619324
        precise_stop = 8633456.173973447
        reraise    = None
        result     = None
        start      = 1618451839.3674812
        stop       = 1618451839.3678367
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule tone_convert.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule tone_convert.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.contrib.tone_convert', '/build/source/build/lib/pypinyin/contrib/tone_convert.py', PosixPath('/build/source/pypinyin/contrib/tone_convert.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.contrib.tone_convert' from '/build/source/build/lib/pypinyin/contrib/tone_convert.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/contrib/tone_convert.py'
        module_name = 'pypinyin.contrib.tone_convert'
        names      = ['pypinyin', 'contrib', 'tone_convert']
        p          = local('/build/source/pypinyin/contrib/tone_convert.py')
        path       = PosixPath('/build/source/pypinyin/contrib/tone_convert.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
___________________ ERROR collecting pypinyin/contrib/uv.py ____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003523174673318863
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.contrib.uv', '/build/source/build/lib/pypinyin/contrib/uv.py', PosixPath('/build/source/pypinyin/contrib/uv.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533d9d0>
        precise_start = 8633456.215075051
        precise_stop = 8633456.215427369
        reraise    = None
        result     = None
        start      = 1618451839.408937
        stop       = 1618451839.4092906
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule uv.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule uv.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.contrib.uv', '/build/source/build/lib/pypinyin/contrib/uv.py', PosixPath('/build/source/pypinyin/contrib/uv.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.contrib.uv' from '/build/source/build/lib/pypinyin/contrib/uv.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/contrib/uv.py'
        module_name = 'pypinyin.contrib.uv'
        names      = ['pypinyin', 'contrib', 'uv']
        p          = local('/build/source/pypinyin/contrib/uv.py')
        path       = PosixPath('/build/source/pypinyin/contrib/uv.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
____________________ ERROR collecting pypinyin/seg/mmseg.py ____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003457069396972656
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.seg.mmseg', '/build/source/build/lib/pypinyin/seg/mmseg.py', PosixPath('/build/source/pypinyin/seg/mmseg.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff16f14c0>
        precise_start = 8633456.259665659
        precise_stop = 8633456.260011366
        reraise    = None
        result     = None
        start      = 1618451839.4535277
        stop       = 1618451839.4538746
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule mmseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule mmseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.seg.mmseg', '/build/source/build/lib/pypinyin/seg/mmseg.py', PosixPath('/build/source/pypinyin/seg/mmseg.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.seg.mmseg' from '/build/source/build/lib/pypinyin/seg/mmseg.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/seg/mmseg.py'
        module_name = 'pypinyin.seg.mmseg'
        names      = ['pypinyin', 'seg', 'mmseg']
        p          = local('/build/source/pypinyin/seg/mmseg.py')
        path       = PosixPath('/build/source/pypinyin/seg/mmseg.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/seg/simpleseg.py __________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00034727156162261963
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.seg.simpleseg', '/build/source/build/lib/pypinyin/seg/simpleseg.py', PosixPath('/build/source/pypinyin/seg/simpleseg.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff16f1040>
        precise_start = 8633456.301599847
        precise_stop = 8633456.301947119
        reraise    = None
        result     = None
        start      = 1618451839.495462
        stop       = 1618451839.4958103
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule simpleseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule simpleseg.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.seg.simpleseg', '/build/source/build/lib/pypinyin/seg/simpleseg.py', PosixPath('/build/source/pypinyin/seg/simpleseg.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.seg.simpleseg' from '/build/source/build/lib/pypinyin/seg/simpleseg.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/seg/simpleseg.py'
        module_name = 'pypinyin.seg.simpleseg'
        names      = ['pypinyin', 'seg', 'simpleseg']
        p          = local('/build/source/pypinyin/seg/simpleseg.py')
        path       = PosixPath('/build/source/pypinyin/seg/simpleseg.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
________________ ERROR collecting pypinyin/style/_constants.py _________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003732386976480484
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style._constants', '/build/source/build/lib/pypinyin/style/_constants.py', PosixPath('/build/source/pypinyin/style/_constants.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff1674f70>
        precise_start = 8633456.38690667
        precise_stop = 8633456.38727991
        reraise    = None
        result     = None
        start      = 1618451839.5807688
        stop       = 1618451839.5811431
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule _constants.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule _constants.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style._constants', '/build/source/build/lib/pypinyin/style/_constants.py', PosixPath('/build/source/pypinyin/style/_constants.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style._constants' from '/build/source/build/lib/pypinyin/style/_constants.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/_constants.py'
        module_name = 'pypinyin.style._constants'
        names      = ['pypinyin', 'style', '_constants']
        p          = local('/build/source/pypinyin/style/_constants.py')
        path       = PosixPath('/build/source/pypinyin/style/_constants.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/style/_utils.py ___________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003542490303516388
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style._utils', '/build/source/build/lib/pypinyin/style/_utils.py', PosixPath('/build/source/pypinyin/style/_utils.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533df70>
        precise_start = 8633456.429202057
        precise_stop = 8633456.429556306
        reraise    = None
        result     = None
        start      = 1618451839.6230638
        stop       = 1618451839.6234193
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule _utils.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule _utils.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style._utils', '/build/source/build/lib/pypinyin/style/_utils.py', PosixPath('/build/source/pypinyin/style/_utils.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style._utils' from '/build/source/build/lib/pypinyin/style/_utils.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/_utils.py'
        module_name = 'pypinyin.style._utils'
        names      = ['pypinyin', 'style', '_utils']
        p          = local('/build/source/pypinyin/style/_utils.py')
        path       = PosixPath('/build/source/pypinyin/style/_utils.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_________________ ERROR collecting pypinyin/style/bopomofo.py __________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00036813318729400635
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.bopomofo', '/build/source/build/lib/pypinyin/style/bopomofo.py', PosixPath('/build/source/pypinyin/style/bopomofo.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533db80>
        precise_start = 8633456.470860986
        precise_stop = 8633456.47122912
        reraise    = None
        result     = None
        start      = 1618451839.664723
        stop       = 1618451839.6650925
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule bopomofo.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule bopomofo.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.bopomofo', '/build/source/build/lib/pypinyin/style/bopomofo.py', PosixPath('/build/source/pypinyin/style/bopomofo.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.bopomofo' from '/build/source/build/lib/pypinyin/style/bopomofo.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/bopomofo.py'
        module_name = 'pypinyin.style.bopomofo'
        names      = ['pypinyin', 'style', 'bopomofo']
        p          = local('/build/source/pypinyin/style/bopomofo.py')
        path       = PosixPath('/build/source/pypinyin/style/bopomofo.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_________________ ERROR collecting pypinyin/style/cyrillic.py __________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003411993384361267
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.cyrillic', '/build/source/build/lib/pypinyin/style/cyrillic.py', PosixPath('/build/source/pypinyin/style/cyrillic.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff533d5e0>
        precise_start = 8633456.513203269
        precise_stop = 8633456.513544468
        reraise    = None
        result     = None
        start      = 1618451839.7070653
        stop       = 1618451839.7074077
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule cyrillic.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule cyrillic.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.cyrillic', '/build/source/build/lib/pypinyin/style/cyrillic.py', PosixPath('/build/source/pypinyin/style/cyrillic.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.cyrillic' from '/build/source/build/lib/pypinyin/style/cyrillic.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/cyrillic.py'
        module_name = 'pypinyin.style.cyrillic'
        names      = ['pypinyin', 'style', 'cyrillic']
        p          = local('/build/source/pypinyin/style/cyrillic.py')
        path       = PosixPath('/build/source/pypinyin/style/cyrillic.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/style/finals.py ___________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00036462582647800446
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.finals', '/build/source/build/lib/pypinyin/style/finals.py', PosixPath('/build/source/pypinyin/style/finals.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f2820>
        precise_start = 8633456.55468802
        precise_stop = 8633456.555052646
        reraise    = None
        result     = None
        start      = 1618451839.7485502
        stop       = 1618451839.748916
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule finals.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule finals.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.finals', '/build/source/build/lib/pypinyin/style/finals.py', PosixPath('/build/source/pypinyin/style/finals.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.finals' from '/build/source/build/lib/pypinyin/style/finals.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/finals.py'
        module_name = 'pypinyin.style.finals'
        names      = ['pypinyin', 'style', 'finals']
        p          = local('/build/source/pypinyin/style/finals.py')
        path       = PosixPath('/build/source/pypinyin/style/finals.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
_________________ ERROR collecting pypinyin/style/initials.py __________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.0003473293036222458
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.initials', '/build/source/build/lib/pypinyin/style/initials.py', PosixPath('/build/source/pypinyin/style/initials.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff5230af0>
        precise_start = 8633456.596587451
        precise_stop = 8633456.59693478
        reraise    = None
        result     = None
        start      = 1618451839.7904494
        stop       = 1618451839.7907977
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule initials.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule initials.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.initials', '/build/source/build/lib/pypinyin/style/initials.py', PosixPath('/build/source/pypinyin/style/initials.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.initials' from '/build/source/build/lib/pypinyin/style/initials.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/initials.py'
        module_name = 'pypinyin.style.initials'
        names      = ['pypinyin', 'style', 'initials']
        p          = local('/build/source/pypinyin/style/initials.py')
        path       = PosixPath('/build/source/pypinyin/style/initials.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
__________________ ERROR collecting pypinyin/style/others.py ___________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00034670159220695496
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.others', '/build/source/build/lib/pypinyin/style/others.py', PosixPath('/build/source/pypinyin/style/others.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff5230c10>
        precise_start = 8633456.639144765
        precise_stop = 8633456.639491467
        reraise    = None
        result     = None
        start      = 1618451839.8330069
        stop       = 1618451839.8333545
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule others.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule others.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.others', '/build/source/build/lib/pypinyin/style/others.py', PosixPath('/build/source/pypinyin/style/others.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.others' from '/build/source/build/lib/pypinyin/style/others.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/others.py'
        module_name = 'pypinyin.style.others'
        names      = ['pypinyin', 'style', 'others']
        p          = local('/build/source/pypinyin/style/others.py')
        path       = PosixPath('/build/source/pypinyin/style/others.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
___________________ ERROR collecting pypinyin/style/tone.py ____________________
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:311: in from_call
    result: Optional[TResult] = func()
        cls        = <class '_pytest.runner.CallInfo'>
        duration   = 0.00042981840670108795
        excinfo    = <ExceptionInfo ImportPathMismatchError('pypinyin.style.tone', '/build/source/build/lib/pypinyin/style/tone.py', PosixPath('/build/source/pypinyin/style/tone.py')) tblen=4>
        func       = <function pytest_make_collect_report.<locals>.<lambda> at 0x7ffff53f2820>
        precise_start = 8633456.716225728
        precise_stop = 8633456.716655547
        reraise    = None
        result     = None
        start      = 1618451839.910087
        stop       = 1618451839.910519
        when       = 'collect'
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/runner.py:341: in <lambda>
    call = CallInfo.from_call(lambda: list(collector.collect()), "collect")
        collector  = <DoctestModule tone.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/doctest.py:532: in collect
    module = import_path(self.fspath)
        MockAwareDocTestFinder = <class '_pytest.doctest.DoctestModule.collect.<locals>.MockAwareDocTestFinder'>
        doctest    = <module 'doctest' from '/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/python3.8/doctest.py'>
        self       = <DoctestModule tone.py>
/nix/store/69jp5jhv1v79zk2dlv5vy9ssz89bik9w-python3.8-pytest-6.2.2/lib/python3.8/site-packages/_pytest/pathlib.py:551: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('pypinyin.style.tone', '/build/source/build/lib/pypinyin/style/tone.py', PosixPath('/build/source/pypinyin/style/tone.py'))
        ignore     = ''
        is_same    = False
        mod        = <module 'pypinyin.style.tone' from '/build/source/build/lib/pypinyin/style/tone.py'>
        mode       = <ImportMode.prepend: 'prepend'>
        module_file = '/build/source/build/lib/pypinyin/style/tone.py'
        module_name = 'pypinyin.style.tone'
        names      = ['pypinyin', 'style', 'tone']
        p          = local('/build/source/pypinyin/style/tone.py')
        path       = PosixPath('/build/source/pypinyin/style/tone.py')
        pkg_path   = PosixPath('/build/source/pypinyin')
        pkg_root   = PosixPath('/build/source')
=========================== short test summary info ============================
ERROR tidy_phrases_dict.py - FileNotFoundError: [Errno 2] No such file or dir...
ERROR pypinyin/__main__.py - _pytest.pathlib.ImportPathMismatchError: ('pypin...
ERROR pypinyin/compat.py - _pytest.pathlib.ImportPathMismatchError: ('pypinyi...
ERROR pypinyin/constants.py - _pytest.pathlib.ImportPathMismatchError: ('pypi...
ERROR pypinyin/converter.py - _pytest.pathlib.ImportPathMismatchError: ('pypi...
ERROR pypinyin/core.py - _pytest.pathlib.ImportPathMismatchError: ('pypinyin....
ERROR pypinyin/phonetic_symbol.py - _pytest.pathlib.ImportPathMismatchError: ...
ERROR pypinyin/phrases_dict.py - _pytest.pathlib.ImportPathMismatchError: ('p...
ERROR pypinyin/pinyin_dict.py - _pytest.pathlib.ImportPathMismatchError: ('py...
ERROR pypinyin/runner.py - _pytest.pathlib.ImportPathMismatchError: ('pypinyi...
ERROR pypinyin/standard.py - _pytest.pathlib.ImportPathMismatchError: ('pypin...
ERROR pypinyin/utils.py - _pytest.pathlib.ImportPathMismatchError: ('pypinyin...
ERROR pypinyin/contrib/_tone_rule.py - _pytest.pathlib.ImportPathMismatchErro...
ERROR pypinyin/contrib/mmseg.py - _pytest.pathlib.ImportPathMismatchError: ('...
ERROR pypinyin/contrib/neutral_tone.py - _pytest.pathlib.ImportPathMismatchEr...
ERROR pypinyin/contrib/tone_convert.py - _pytest.pathlib.ImportPathMismatchEr...
ERROR pypinyin/contrib/uv.py - _pytest.pathlib.ImportPathMismatchError: ('pyp...
ERROR pypinyin/seg/mmseg.py - _pytest.pathlib.ImportPathMismatchError: ('pypi...
ERROR pypinyin/seg/simpleseg.py - _pytest.pathlib.ImportPathMismatchError: ('...
ERROR pypinyin/style/_constants.py - _pytest.pathlib.ImportPathMismatchError:...
ERROR pypinyin/style/_utils.py - _pytest.pathlib.ImportPathMismatchError: ('p...
ERROR pypinyin/style/bopomofo.py - _pytest.pathlib.ImportPathMismatchError: (...
ERROR pypinyin/style/cyrillic.py - _pytest.pathlib.ImportPathMismatchError: (...
ERROR pypinyin/style/finals.py - _pytest.pathlib.ImportPathMismatchError: ('p...
ERROR pypinyin/style/initials.py - _pytest.pathlib.ImportPathMismatchError: (...
ERROR pypinyin/style/others.py - _pytest.pathlib.ImportPathMismatchError: ('p...
ERROR pypinyin/style/tone.py - _pytest.pathlib.ImportPathMismatchError: ('pyp...
!!!!!!!!!!!!!!!!!!! Interrupted: 27 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 27 errors in 3.91s ==============================
```
