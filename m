From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] antlr4: 4.8.x -> 4.11.x
Date: Wed, 28 Dec 2022 10:17:55 +0000
Message-ID: <207851.rc1058240518@nixpkgs.nixlore.dev>
In-Reply-To: <207851.rc1057920889@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev> <207851.rc1057920889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851#discussion_r1058240518
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
> @@ -26,8 +27,33 @@ buildPythonPackage rec {
> [...]
> +  disabledTestPaths = [
> +    # test fixtures are incompatible with more recent antlr4 versions
> +    "tests/compiler/macros_imports_test.py"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "explorerscript"
> +  ];

Yeah, that seems to have done something. But it looks liker newer antlr4-python-runtime versions return a list, were previous ones returned a string. Maybe it's best to take this upstream now.
```python
============================= test session starts ==============================
platform linux -- Python 3.10.9, pytest-7.1.3, pluggy-1.0.0
rootdir: /build/source
collected 12 items                                                             

tests/compiler/macros_imports_test.py FFFFFFFFFFFF                       [100%]

=================================== FAILURES ===================================
______________________ MacrosImportsTestCase.test_complex ______________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_complex>

    def test_complex(self):
>       self.assert_can_compile("test_complex")

tests/compiler/macros_imports_test.py:60: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff62a7dc0>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_complex'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
___________________ MacrosImportsTestCase.test_err_notfound ____________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_err_notfound>

    def test_err_notfound(self):
>       self.assert_can_not_compile("test_err_notfound", SsbCompilerError)

tests/compiler/macros_imports_test.py:63: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:78: in assert_can_not_compile
    self.assertRaises(error, self.compile, fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
____________________ MacrosImportsTestCase.test_err_params _____________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_err_params>

    def test_err_params(self):
>       self.assert_can_not_compile("test_err_params", ValueError)

tests/compiler/macros_imports_test.py:66: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:78: in assert_can_not_compile
    self.assertRaises(error, self.compile, fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
__________________ MacrosImportsTestCase.test_err_recursion1 ___________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_err_recursion1>

    def test_err_recursion1(self):
>       self.assert_can_not_compile("test_err_recursion1", SsbCompilerError)

tests/compiler/macros_imports_test.py:69: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:78: in assert_can_not_compile
    self.assertRaises(error, self.compile, fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
__________________ MacrosImportsTestCase.test_err_recursion2 ___________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_err_recursion2>

    def test_err_recursion2(self):
>       self.assert_can_not_compile("test_err_recursion2", SsbCompilerError)

tests/compiler/macros_imports_test.py:72: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:78: in assert_can_not_compile
    self.assertRaises(error, self.compile, fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
______________________ MacrosImportsTestCase.test_nested _______________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_nested>

    def test_nested(self):
>       self.assert_can_compile("test_nested")

tests/compiler/macros_imports_test.py:48: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff62c65f0>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_nested'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
___________________ MacrosImportsTestCase.test_nested_chain ____________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_nested_chain>

    def test_nested_chain(self):
>       self.assert_can_compile("test_nested_chain")

tests/compiler/macros_imports_test.py:51: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff6467550>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_nested_chain'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
____________________ MacrosImportsTestCase.test_other_file _____________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_other_file>

    def test_other_file(self):
>       self.assert_can_compile("test_other_file")

tests/compiler/macros_imports_test.py:54: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff676ad70>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_other_file'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
_____________________ MacrosImportsTestCase.test_other_two _____________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_other_two>

    def test_other_two(self):
>       self.assert_can_compile("test_other_two")

tests/compiler/macros_imports_test.py:57: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff6a20b80>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_other_two'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
______________________ MacrosImportsTestCase.test_simple1 ______________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_simple1>

    def test_simple1(self):
>       self.assert_can_compile("test_simple1")

tests/compiler/macros_imports_test.py:39: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff62c6320>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_simple1'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
______________________ MacrosImportsTestCase.test_simple2 ______________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_simple2>

    def test_simple2(self):
>       self.assert_can_compile("test_simple2")

tests/compiler/macros_imports_test.py:42: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff62a57e0>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_simple2'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
___________________ MacrosImportsTestCase.test_simple3_chain ___________________

self = <tests.compiler.macros_imports_test.MacrosImportsTestCase testMethod=test_simple3_chain>

    def test_simple3_chain(self):
>       self.assert_can_compile("test_simple3_chain")

tests/compiler/macros_imports_test.py:45: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/compiler/macros_imports_test.py:75: in assert_can_compile
    self.compile(fixture_name)
tests/compiler/macros_imports_test.py:87: in compile
    compiler.compile(exps_source, fixture_path)
explorerscript/ssb_converting/ssb_compiler.py:133: in compile
    for subfile_path in self._resolve_imported_file(os.path.dirname(file_name)):
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <explorerscript.ssb_converting.ssb_compiler.ExplorerScriptSsbCompiler object at 0x7ffff649aef0>
dir_name = '/build/source/tests/fixtures/compiler/macros_imports_test/test_simple3_chain'

    def _resolve_imported_file(self, dir_name):
        """
        Returns the full paths to all imports specified in self.imports.
        If any file can not be found, raises an SsbCompilerError.
        """
        fs = []
        for import_file in self.imports:
>           if import_file.startswith('.') or import_file.startswith('/'):
E           AttributeError: 'list' object has no attribute 'startswith'

explorerscript/ssb_converting/ssb_compiler.py:204: AttributeError
