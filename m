From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Fri, 30 Oct 2020 02:28:14 +0000
Message-ID: <102100.rc514721841@nixpkgs.nixlore.dev>
In-Reply-To: <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev> <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#discussion_r514721841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,24 +1,49 @@
> [...]
> +  propagatedBuildInputs = [ numpy pyqt5 scipy pyopengl h5py ];
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = with pkgs.qt5; ''
> +    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
> +    export QT_QPA_PLATFORM=offscreen
> +

```suggestion
    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
```

Export that for darwin which should fix the tests.

```
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
  /private/tmp/nix-build-python3.8-pyqtgraph-0.11.0.drv-0/source/pyqtgraph/functions.py:376: DeprecationWarning: an integer is required (got type float).  Implicit conversion to integers using __int__ is deprecated, and may be removed in a future version of Python.
    c.setHsv(h, sat, v)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==== 126 passed, 4 skipped, 7 deselected, 83 warnings in 208.86s (0:03:28) =====
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
pytestcachePhase
/nix/store/qjls96yagpqlkggzrcjrfp2ja01832yb-python3.8-pyqtgraph-0.11.0
```
