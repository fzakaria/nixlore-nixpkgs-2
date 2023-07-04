From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyter-book: Unable to build the default template
Date: Tue, 04 Jul 2023 15:16:37 +0000
Message-ID: <241503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241503
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `jupyter-book` package, added in https://github.com/NixOS/nixpkgs/pull/179773, does not work in practice. The `build` command throws a Python runtime exception.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a default book: https://jupyterbook.org/en/stable/start/create.html
2. Run `jupyter-book build .` on that directory

Expect this error:
```
❯ nix run nixpkgs#python310Packages.jupyter-book build .
Running Jupyter-Book v0.15.1
Source Folder: /private/tmp/myjup
Config Path: /private/tmp/myjup/_config.yml
Output Path: /private/tmp/myjup/_build/html
[sphinxcontrib-bibtex] Beware that docutils versions 0.18 and 0.19 (you are running 0.19) are known to generate invalid html for citations. If this issue affects you, please use docutils<0.18 (or >=0.20 once released) instead. For more details, see https://sourceforge.net/p/docutils/patches/195/
Running Sphinx v5.3.0

Exception occurred:
  File "/nix/store/q1pv185a6y3ahfg376y60cw42g4y25a3-python3.10-myst-nb-0.17.2/lib/python3.10/site-packages/myst_nb/sphinx_.py", line 16, in <module>
    from myst_parser.mdit_to_docutils.sphinx_ import SphinxRenderer, create_warning
ImportError: cannot import name 'create_warning' from 'myst_parser.mdit_to_docutils.sphinx_' (/nix/store/6vzjd0fbw3yk5vr2xdryp1jh4y5shy4w-python3.10-myst-parser-1.0.0/lib/python3.10/site-packages/myst_parser/mdit_to_docutils/sphinx_.py)
The full traceback has been saved in /tmp/sphinx-err-ohwt_rcq.log, if you want to report the issue to the developers.
Please also report this if it was a user error, so that a better error message can be provided next time.
A bug report can be filed in the tracker at <https://github.com/sphinx-doc/sphinx/issues>. Thanks!
Traceback (most recent call last):
  File "/nix/store/7640wfkiggkrsink2c0w72jzahgvxwhv-python3.10-jupyter-book-0.15.1/lib/python3.10/site-packages/jupyter_book/sphinx.py", line 114, in build_sphinx
    app = Sphinx(
  File "/nix/store/0pqk5li0cnibqljybk03045gv0vhd117-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/application.py", line 223, in __init__
    self.setup_extension(extension)
  File "/nix/store/0pqk5li0cnibqljybk03045gv0vhd117-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/application.py", line 398, in setup_extension
    self.registry.load_extension(self, extname)
  File "/nix/store/0pqk5li0cnibqljybk03045gv0vhd117-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/registry.py", line 472, in load_extension
    metadata = setup(app)
  File "/nix/store/q1pv185a6y3ahfg376y60cw42g4y25a3-python3.10-myst-nb-0.17.2/lib/python3.10/site-packages/myst_nb/__init__.py", line 8, in setup
    from .sphinx_ext import sphinx_setup
  File "/nix/store/q1pv185a6y3ahfg376y60cw42g4y25a3-python3.10-myst-nb-0.17.2/lib/python3.10/site-packages/myst_nb/sphinx_ext.py", line 23, in <module>
    from myst_nb.sphinx_ import (
  File "/nix/store/q1pv185a6y3ahfg376y60cw42g4y25a3-python3.10-myst-nb-0.17.2/lib/python3.10/site-packages/myst_nb/sphinx_.py", line 16, in <module>
    from myst_parser.mdit_to_docutils.sphinx_ import SphinxRenderer, create_warning
ImportError: cannot import name 'create_warning' from 'myst_parser.mdit_to_docutils.sphinx_' (/nix/store/6vzjd0fbw3yk5vr2xdryp1jh4y5shy4w-python3.10-myst-parser-1.0.0/lib/python3.10/site-packages/myst_parser/mdit_to_docutils/sphinx_.py)

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/7640wfkiggkrsink2c0w72jzahgvxwhv-python3.10-jupyter-book-0.15.1/bin/.jupyter-book-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/m793f1z61bf1mg5sdy7675q6lbpihfv2-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1130, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/m793f1z61bf1mg5sdy7675q6lbpihfv2-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1055, in main
    rv = self.invoke(ctx)
  File "/nix/store/m793f1z61bf1mg5sdy7675q6lbpihfv2-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1657, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/m793f1z61bf1mg5sdy7675q6lbpihfv2-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1404, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/m793f1z61bf1mg5sdy7675q6lbpihfv2-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 760, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/7640wfkiggkrsink2c0w72jzahgvxwhv-python3.10-jupyter-book-0.15.1/lib/python3.10/site-packages/jupyter_book/cli/main.py", line 317, in build
    builder_specific_actions(
  File "/nix/store/7640wfkiggkrsink2c0w72jzahgvxwhv-python3.10-jupyter-book-0.15.1/lib/python3.10/site-packages/jupyter_book/cli/main.py", line 525, in builder_specific_actions
    raise RuntimeError(_message_box(msg, color="red", doprint=False)) from result
RuntimeError:
===============================================================================

There was an error in building your book. Look above for the cause.

===============================================================================
```
### Expected behavior
The book builds.

### Notify maintainers

@marsam

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241503
