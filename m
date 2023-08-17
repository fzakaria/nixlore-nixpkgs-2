From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Thu, 17 Aug 2023 04:52:10 +0000
Message-ID: <241698.c1681610548@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#issuecomment-1681610548
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a reproducible error case by adding this file to the root of nixpkgs.
```yaml
# .pre-commit-config.yaml
repos:
  - repo: meta
    hooks:
      - id: identity
```


```bash
$ nix-build -A pre-commit
$ result/bin/pre-commit install #probably?
$ result/bin/pre-commit install-hooks #probably?
$ result/bin/pre-commit run --all-files
# see error loading identity
```

Looking at the output wrapped program I can see the first level wrapper isn't setting `PYTHON_PATH`. It does set up and exports `PATH` and `PYTHONNOUSERSITE`. (`$ cat result/bin/precomit`) The wrapped/exec'd `.pre-commit-wrapped` has an import statement that sets up all the needed imports to run the program. (which is why it runs)

Since the meta sub modules are just being invoked with, effectively, `python -m pre-comit....` not setting PYTHON_PATH in the wrapping process means the `-m` call is missing all the import setup in the wrapped import statments. (see https://docs.python.org/3/using/cmdline.html#environment-variables for other envvars python looks for during invocation)

The good news is there's a simple fix to just have the wrapper set `PYTHON_PATH` via https://github.com/NixOS/nixpkgs/blob/31b1973dc4eead85949acbfcbab0bf010de168a2/pkgs/development/interpreters/python/mk-python-derivation.nix#L64-L66 (note this can be `--set or --prefix` whichever makes more sense for the expected behaviour)

```diff
diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index ded7b3290d3c..b6fe67715cce 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -101,6 +101,8 @@ buildPythonApplication rec {
     deactivate
   '';
 
+  makeWrapperArgs = ''--set PYTHONPATH $PYTHONPATH'';
+
   # Propagating dependencies leaks them through $PYTHONPATH which causes issues
   # when used in nix-shell.
   postFixup = ''
```
