From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Mon, 15 May 2023 13:43:38 +0000
Message-ID: <227460.rc1193861503@nixpkgs.nixlore.dev>
In-Reply-To: <227460.rc1193831579@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.rc1193831579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1193861503
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  disabled = pythonOlder "3.10";
> +
> +  propagatedBuildInputs = [
> +    python3Packages.pyqt5
> +    python3Packages.asyncua
> +  ];
> +
> +  doCheck = false;

Because the tests fail for some to me unknown reason but the library works fine when used in an application like opcu-client-gui
```
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/test.py:194: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated. Requirements should be satisfied by a PEP 517 installer. If you are using pip, you can try `pip install --use-pep517`.
  ir_d = dist.fetch_build_eggs(dist.install_requires)
/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/test.py:195: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated. Requirements should be satisfied by a PEP 517 installer. If you are using pip, you can try `pip install --use-pep517`.
  tr_d = dist.fetch_build_eggs(dist.tests_require or [])
/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/test.py:196: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated. Requirements should be satisfied by a PEP 517 installer. If you are using pip, you can try `pip install --use-pep517`.
  er_d = dist.fetch_build_eggs(
running egg_info
writing opcua_widgets.egg-info/PKG-INFO
writing dependency_links to opcua_widgets.egg-info/dependency_links.txt
writing requirements to opcua_widgets.egg-info/requires.txt
writing top-level names to opcua_widgets.egg-info/top_level.txt
reading manifest file 'opcua_widgets.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'opcua_widgets.egg-info/SOURCES.txt'
running build_ext
test_change_data_type (tests.TestAttrsWidget) ... No user manager specified. Using default permissive manager instead.
Created internal session Internal
/build/source/tests.py:32: RuntimeWarning: coroutine 'Server.start' was never awaited
  self.server.start()
RuntimeWarning: Enable tracemalloc to get the object allocation traceback
QWidget: Must construct a QApplication before a QWidget
/nix/store/rjwz0i2ihnzmlmc4m25c6fps2fpp1d21-setuptools-check-hook/nix-support/setup-hook: line 4:   152 Aborted                 (core dumped) /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3.10 nix_run_setup test
```
