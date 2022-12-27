From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] antlr4: 4.8.x -> 4.11.x
Date: Tue, 27 Dec 2022 22:00:24 +0000
Message-ID: <207851.rc1057932664@nixpkgs.nixlore.dev>
In-Reply-To: <207851.rc1057920889@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev> <207851.rc1057920889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851#discussion_r1057932664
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

Feel free to propose a way to do that. This is the error I run into when running the tests.
```pytb
____________ ERROR collecting tests/compiler/macros_imports_test.py ____________
tests/compiler/macros_imports_test.py:27: in <module>
    from explorerscript.ssb_converting.ssb_compiler import ExplorerScriptSsbCompiler
explorerscript/ssb_converting/ssb_compiler.py:29: in <module>
    from explorerscript.explorerscript_reader import ExplorerScriptReader
explorerscript/explorerscript_reader.py:25: in <module>
    from explorerscript.antlr.ExplorerScriptLexer import ExplorerScriptLexer
explorerscript/antlr/ExplorerScriptLexer.py:371: in <module>
    class ExplorerScriptLexer(Lexer):
explorerscript/antlr/ExplorerScriptLexer.py:373: in ExplorerScriptLexer
    atn = ATNDeserializer().deserialize(serializedATN())
/nix/store/hjqv9m18z9233bblqlw9lrdng39f830c-python3.10-antlr4-python3-runtime-4.11.1/lib/python3.10/site-packages/antlr4/atn/ATNDeserializer.py:28: in deserialize
    self.checkVersion()
/nix/store/hjqv9m18z9233bblqlw9lrdng39f830c-python3.10-antlr4-python3-runtime-4.11.1/lib/python3.10/site-packages/antlr4/atn/ATNDeserializer.py:50: in checkVersion
    raise Exception("Could not deserialize ATN with version " + str(version) + " (expected " + str(SERIALIZED_VERSION) + ").")
E   Exception: Could not deserialize ATN with version  (expected 4).
```
