From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Wed, 12 Jul 2023 12:30:19 +0000
Message-ID: <177038.rc1261106800@nixpkgs.nixlore.dev>
In-Reply-To: <177038.rc1260287055@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.rc1260287055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r1261106800
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    dash
> +  ];
> +
> +  # Strange test failure:
> +  # TypeError: calling <class 'dash_bootstrap_components._components.CardImg.CardImg'> returned CardImg(None), not a test
> +  doCheck = false;

Yes, if I only add `pytestCheckHook`, it fails with the following log tail:

```
Successfully installed dash-bootstrap-components-1.1.0
/build/dash-bootstrap-components-1.1.0
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1zxa8mzwyrzzh6jg10l4gyaa1z4mjbq-python3.10-dash-bootstrap-components-1.1.0
checking for references to /build/ in /nix/store/k1zxa8mzwyrzzh6jg10l4gyaa1z4mjbq-python3.10-dash-bootstrap-components-1.1.0...
patching script interpreter paths in /nix/store/k1zxa8mzwyrzzh6jg10l4gyaa1z4mjbq-python3.10-dash-bootstrap-components-1.1.0
stripping (with command strip and flags -S -p) in  /nix/store/k1zxa8mzwyrzzh6jg10l4gyaa1z4mjbq-python3.10-dash-bootstrap-components-1.1.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/8jzfx7bxgxjic5cj69i8bj1bib5zd21d-python3.10-dash-bootstrap-components-1.1.0-dist
checking for references to /build/ in /nix/store/8jzfx7bxgxjic5cj69i8bj1bib5zd21d-python3.10-dash-bootstrap-components-1.1.0-dist...
patching script interpreter paths in /nix/store/8jzfx7bxgxjic5cj69i8bj1bib5zd21d-python3.10-dash-bootstrap-components-1.1.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: dash_bootstrap_components
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0
rootdir: /build/dash-bootstrap-components-1.1.0, configfile: pyproject.toml
plugins: dash-2.10.2
collecting ... ^Mcollected 0 items                                                              

============================ no tests ran in 0.02s =============================
```

If I also add a line `pytestFlagsArray = [ "tests/" ];` I get:
```
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0
       > rootdir: /build/dash-bootstrap-components-1.1.0, configfile: pyproject.toml
       > plugins: dash-2.10.2
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.00s =============================
       > ERROR: file or directory not found: tests/
```
But this is probably due to me barely understanding python or the nixpkgs python setup.
