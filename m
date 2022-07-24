From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Sun, 24 Jul 2022 17:55:45 +0000
Message-ID: <180229.rc928292321@nixpkgs.nixlore.dev>
In-Reply-To: <180229.rc922749946@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.rc922749946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r928292321
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "torpy";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ni7GcpkxzAMtP4wBOFsi4KnxK+nC0XCZR/2Z/eS/C+w=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    pytest

@SuperSandro2000  Yes, the package is running the tests when it is being built.
buildlog
<pre>`
building '/nix/store/40wdb2js27xyag953lidf6qb5iw87jkg-python3.9-torpy-1.1.6.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/mvaq15lh29diimcjlpdi827zjxycsshg-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/torpy
copying torpy/consesus.py -> build/lib/torpy
copying torpy/guard.py -> build/lib/torpy
copying torpy/stream.py -> build/lib/torpy
copying torpy/parsers.py -> build/lib/torpy
copying torpy/__main__.py -> build/lib/torpy
copying torpy/crypto.py -> build/lib/torpy
copying torpy/cells.py -> build/lib/torpy
copying torpy/client.py -> build/lib/torpy
copying torpy/hiddenservice.py -> build/lib/torpy
copying torpy/keyagreement.py -> build/lib/torpy
copying torpy/__init__.py -> build/lib/torpy
copying torpy/utils.py -> build/lib/torpy
copying torpy/crypto_common.py -> build/lib/torpy
copying torpy/cell_socket.py -> build/lib/torpy
copying torpy/crypto_state.py -> build/lib/torpy
copying torpy/cache_storage.py -> build/lib/torpy
copying torpy/circuit.py -> build/lib/torpy
copying torpy/dirs.py -> build/lib/torpy
creating build/lib/tests
creating build/lib/tests/integration
copying tests/integration/test_integration.py -> build/lib/tests/integration
copying tests/integration/__init__.py -> build/lib/tests/integration
creating build/lib/tests/unittest
copying tests/unittest/test_consensus.py -> build/lib/tests/unittest
copying tests/unittest/__init__.py -> build/lib/tests/unittest
copying tests/unittest/test_crypto.py -> build/lib/tests/unittest
copying tests/unittest/test_hiddenservice.py -> build/lib/tests/unittest
copying tests/unittest/test_parsers.py -> build/lib/tests/unittest
copying tests/unittest/test_documents.py -> build/lib/tests/unittest
creating build/lib/torpy/http
copying torpy/http/requests.py -> build/lib/torpy/http
copying torpy/http/base.py -> build/lib/torpy/http
copying torpy/http/client.py -> build/lib/torpy/http
copying torpy/http/adapter.py -> build/lib/torpy/http
copying torpy/http/__init__.py -> build/lib/torpy/http
copying torpy/http/urlopener.py -> build/lib/torpy/http
creating build/lib/torpy/documents
copying torpy/documents/dir_key_certificate.py -> build/lib/torpy/documents
copying torpy/documents/network_status.py -> build/lib/torpy/documents
copying torpy/documents/network_status_diff.py -> build/lib/torpy/documents
copying torpy/documents/items.py -> build/lib/torpy/documents
copying torpy/documents/__init__.py -> build/lib/torpy/documents
copying torpy/documents/factory.py -> build/lib/torpy/documents
copying torpy/documents/basics.py -> build/lib/torpy/documents
creating build/lib/torpy/cli
copying torpy/cli/__init__.py -> build/lib/torpy/cli
copying torpy/cli/console.py -> build/lib/torpy/cli
copying torpy/cli/socks.py -> build/lib/torpy/cli
/nix/store/cnnykza37klyikkzb2dwjh1kbhvyhrc9-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/tests
creating build/bdist.linux-x86_64/wheel/tests/integration
copying build/lib/tests/integration/test_integration.py -> build/bdist.linux-x86_64/wheel/tests/integration
copying build/lib/tests/integration/__init__.py -> build/bdist.linux-x86_64/wheel/tests/integration
creating build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/test_consensus.py -> build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/__init__.py -> build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/test_crypto.py -> build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/test_hiddenservice.py -> build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/test_parsers.py -> build/bdist.linux-x86_64/wheel/tests/unittest
copying build/lib/tests/unittest/test_documents.py -> build/bdist.linux-x86_64/wheel/tests/unittest
creating build/bdist.linux-x86_64/wheel/torpy
creating build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/requests.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/base.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/client.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/adapter.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/__init__.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/http/urlopener.py -> build/bdist.linux-x86_64/wheel/torpy/http
copying build/lib/torpy/consesus.py -> build/bdist.linux-x86_64/wheel/torpy
creating build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/dir_key_certificate.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/network_status.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/network_status_diff.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/items.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/__init__.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/factory.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/documents/basics.py -> build/bdist.linux-x86_64/wheel/torpy/documents
copying build/lib/torpy/guard.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/stream.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/parsers.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/__main__.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/crypto.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/cells.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/client.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/hiddenservice.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/keyagreement.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/__init__.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/utils.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/crypto_common.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/cell_socket.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/crypto_state.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/cache_storage.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/circuit.py -> build/bdist.linux-x86_64/wheel/torpy
copying build/lib/torpy/dirs.py -> build/bdist.linux-x86_64/wheel/torpy
creating build/bdist.linux-x86_64/wheel/torpy/cli
copying build/lib/torpy/cli/__init__.py -> build/bdist.linux-x86_64/wheel/torpy/cli
copying build/lib/torpy/cli/console.py -> build/bdist.linux-x86_64/wheel/torpy/cli
copying build/lib/torpy/cli/socks.py -> build/bdist.linux-x86_64/wheel/torpy/cli
running install_egg_info
running egg_info
creating torpy.egg-info
writing torpy.egg-info/PKG-INFO
writing dependency_links to torpy.egg-info/dependency_links.txt
writing entry points to torpy.egg-info/entry_points.txt
writing requirements to torpy.egg-info/requires.txt
writing top-level names to torpy.egg-info/top_level.txt
writing manifest file 'torpy.egg-info/SOURCES.txt'
reading manifest file 'torpy.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'torpy.egg-info/SOURCES.txt'
Copying torpy.egg-info to build/bdist.linux-x86_64/wheel/torpy-1.1.6-py3.9.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/torpy-1.1.6.dist-info/WHEEL
creating 'dist/torpy-1.1.6-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'tests/integration/__init__.py'
adding 'tests/integration/test_integration.py'
adding 'tests/unittest/__init__.py'
adding 'tests/unittest/test_consensus.py'
adding 'tests/unittest/test_crypto.py'
adding 'tests/unittest/test_documents.py'
adding 'tests/unittest/test_hiddenservice.py'
adding 'tests/unittest/test_parsers.py'
adding 'torpy/__init__.py'
adding 'torpy/__main__.py'
adding 'torpy/cache_storage.py'
adding 'torpy/cell_socket.py'
adding 'torpy/cells.py'
adding 'torpy/circuit.py'
adding 'torpy/client.py'
adding 'torpy/consesus.py'
adding 'torpy/crypto.py'
adding 'torpy/crypto_common.py'
adding 'torpy/crypto_state.py'
adding 'torpy/dirs.py'
adding 'torpy/guard.py'
adding 'torpy/hiddenservice.py'
adding 'torpy/keyagreement.py'
adding 'torpy/parsers.py'
adding 'torpy/stream.py'
adding 'torpy/utils.py'
adding 'torpy/cli/__init__.py'
adding 'torpy/cli/console.py'
adding 'torpy/cli/socks.py'
adding 'torpy/documents/__init__.py'
adding 'torpy/documents/basics.py'
adding 'torpy/documents/dir_key_certificate.py'
adding 'torpy/documents/factory.py'
adding 'torpy/documents/items.py'
adding 'torpy/documents/network_status.py'
adding 'torpy/documents/network_status_diff.py'
adding 'torpy/http/__init__.py'
adding 'torpy/http/adapter.py'
adding 'torpy/http/base.py'
adding 'torpy/http/client.py'
adding 'torpy/http/requests.py'
adding 'torpy/http/urlopener.py'
adding 'torpy-1.1.6.dist-info/METADATA'
adding 'torpy-1.1.6.dist-info/WHEEL'
adding 'torpy-1.1.6.dist-info/entry_points.txt'
adding 'torpy-1.1.6.dist-info/top_level.txt'
adding 'torpy-1.1.6.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./torpy-1.1.6-py3-none-any.whl
Requirement already satisfied: cryptography>=3.2 in /nix/store/1lbnwn62gqnkrwcbbmid6vvqr2widnap-python3.9-cryptography-37.0.2/lib/python3.9/site-packages (from torpy==1.1.6) (37.0.2)
Requirement already satisfied: cffi>=1.12 in /nix/store/s0iwjr6ylysqb0p29zq4bca4iw6ba9i5-python3.9-cffi-1.15.0/lib/python3.9/site-packages (from cryptography>=3.2->torpy==1.1.6) (1.15.0)
Requirement already satisfied: pycparser in /nix/store/dz79m8xdaj3sxg67mnw101h9csb25jhb-python3.9-pycparser-2.21/lib/python3.9/site-packages (from cffi>=1.12->cryptography>=3.2->torpy==1.1.6) (2.21)
Installing collected packages: torpy
Successfully installed torpy-1.1.6
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6
strip is /nix/store/6mx62f4mdv5y1awi7y2mp23a76gg0ba7-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6/lib  /nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6/bin
patching script interpreter paths in /nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6
checking for references to /build/ in /nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6...
Rewriting #!/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13/bin/python3.9 to #!/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13
wrapping `/nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6/bin/torpy_cli'...
Rewriting #!/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13/bin/python3.9 to #!/nix/store/9xnq0r2a14s9qc5c27ppzq1p7j8wqx22-python3-3.9.13
wrapping `/nix/store/snnw3id7vvz3fjvxa0y9dj8m2gdfsqir-python3.9-torpy-1.1.6/bin/torpy_socks'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cryptography
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing torpy.egg-info/PKG-INFO
writing dependency_links to torpy.egg-info/dependency_links.txt
writing entry points to torpy.egg-info/entry_points.txt
writing requirements to torpy.egg-info/requires.txt
writing top-level names to torpy.egg-info/top_level.txt
reading manifest file 'torpy.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'torpy.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
pytestcachePhase
pytestRemoveBytecodePhase
pytestcachePhase
pytestRemoveBytecodePhase
building '/nix/store/la4qbqfb6wh5xl9flfdm43p3jgy5p7ji-builder.pl.drv'...
building '/nix/store/dbw95mj8vi236x3wp18p8daq8k33x8pn-python3-3.9.13-env.drv'...
created 294 symlinks in user environment
(en_US.UTF-8)
`</pre>
