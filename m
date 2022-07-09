From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Sat, 09 Jul 2022 06:08:40 +0000
Message-ID: <176525.c1179487137@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1179487137
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix.conf`:
```
sandbox = true
# https://github.com/NixOS/nix/issues/2732#issuecomment-474150868
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /nix/var/cache /usr/lib /private/tmp /private/var/tmp /usr/bin/env
```
The dependency `jupyter_server` fails to build (on Darwin, of course), but with just 1 failed test that could be disabled. I may investigate more tomorrow.

Full log:
```
$ nix build --arg overlays [] --json --log-format bar-with-logs -f . python39Packages.jupyterlab_server
python3.9-jupyter_server> Sourcing python-remove-tests-dir-hook
python3.9-jupyter_server> Sourcing python-catch-conflicts-hook.sh
python3.9-jupyter_server> Sourcing python-remove-bin-bytecode-hook.sh
python3.9-jupyter_server> Sourcing setuptools-build-hook
python3.9-jupyter_server> Using setuptoolsBuildPhase
python3.9-jupyter_server> Using setuptoolsShellHook
python3.9-jupyter_server> Sourcing pip-install-hook
python3.9-jupyter_server> Using pipInstallPhase
python3.9-jupyter_server> Sourcing python-imports-check-hook.sh
python3.9-jupyter_server> Using pythonImportsCheckPhase
python3.9-jupyter_server> Sourcing python-namespaces-hook
python3.9-jupyter_server> Sourcing setuptools-check-hook
python3.9-jupyter_server> Using setuptoolsCheckPhase
python3.9-jupyter_server> Sourcing pytest-check-hook
python3.9-jupyter_server> Using pytestCheckPhase
python3.9-jupyter_server> Removing setuptoolsCheckPhase
python3.9-jupyter_server> unpacking sources
python3.9-jupyter_server> unpacking source archive /nix/store/lranl3202v88gf5rj628s3zcv8g7xj7p-jupyter_server-1.17.1.tar.gz
python3.9-jupyter_server> source root is jupyter_server-1.17.1
python3.9-jupyter_server> setting SOURCE_DATE_EPOCH to timestamp 1654622196 of file jupyter_server-1.17.1/setup.cfg
python3.9-jupyter_server> patching sources
python3.9-jupyter_server> configuring
python3.9-jupyter_server> no configure script, doing nothing
python3.9-jupyter_server> building
python3.9-jupyter_server> Executing setuptoolsBuildPhase
python3.9-jupyter_server> running bdist_wheel
python3.9-jupyter_server> running build
python3.9-jupyter_server> running build_py
python3.9-jupyter_server> creating build
python3.9-jupyter_server> creating build/lib
python3.9-jupyter_server> creating build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/transutils.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/traittypes.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/config_manager.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/_version.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/log.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/_tz.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/__init__.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/utils.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/serverapp.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/_sysinfo.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/__main__.py -> build/lib/jupyter_server
python3.9-jupyter_server> copying jupyter_server/pytest_plugin.py -> build/lib/jupyter_server
python3.9-jupyter_server> creating build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/config.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/handler.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/serverextension.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/__init__.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/application.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/utils.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> copying jupyter_server/extension/manager.py -> build/lib/jupyter_server/extension
python3.9-jupyter_server> creating build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/logout.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/authorizer.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/decorator.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/security.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/__init__.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/utils.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/login.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> copying jupyter_server/auth/__main__.py -> build/lib/jupyter_server/auth
python3.9-jupyter_server> creating build/lib/jupyter_server/terminal
python3.9-jupyter_server> copying jupyter_server/terminal/terminalmanager.py -> build/lib/jupyter_server/terminal
python3.9-jupyter_server> copying jupyter_server/terminal/handlers.py -> build/lib/jupyter_server/terminal
python3.9-jupyter_server> copying jupyter_server/terminal/__init__.py -> build/lib/jupyter_server/terminal
python3.9-jupyter_server> copying jupyter_server/terminal/api_handlers.py -> build/lib/jupyter_server/terminal
python3.9-jupyter_server> creating build/lib/jupyter_server/view
python3.9-jupyter_server> copying jupyter_server/view/handlers.py -> build/lib/jupyter_server/view
python3.9-jupyter_server> copying jupyter_server/view/__init__.py -> build/lib/jupyter_server/view
python3.9-jupyter_server> creating build/lib/jupyter_server/files
python3.9-jupyter_server> copying jupyter_server/files/handlers.py -> build/lib/jupyter_server/files
python3.9-jupyter_server> copying jupyter_server/files/__init__.py -> build/lib/jupyter_server/files
python3.9-jupyter_server> creating build/lib/jupyter_server/nbconvert
python3.9-jupyter_server> copying jupyter_server/nbconvert/handlers.py -> build/lib/jupyter_server/nbconvert
python3.9-jupyter_server> copying jupyter_server/nbconvert/__init__.py -> build/lib/jupyter_server/nbconvert
python3.9-jupyter_server> creating build/lib/jupyter_server/prometheus
python3.9-jupyter_server> copying jupyter_server/prometheus/metrics.py -> build/lib/jupyter_server/prometheus
python3.9-jupyter_server> copying jupyter_server/prometheus/__init__.py -> build/lib/jupyter_server/prometheus
python3.9-jupyter_server> copying jupyter_server/prometheus/log_functions.py -> build/lib/jupyter_server/prometheus
python3.9-jupyter_server> creating build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/__init__.py -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> creating build/lib/jupyter_server/kernelspecs
python3.9-jupyter_server> copying jupyter_server/kernelspecs/handlers.py -> build/lib/jupyter_server/kernelspecs
python3.9-jupyter_server> copying jupyter_server/kernelspecs/__init__.py -> build/lib/jupyter_server/kernelspecs
python3.9-jupyter_server> creating build/lib/jupyter_server/base
python3.9-jupyter_server> copying jupyter_server/base/handlers.py -> build/lib/jupyter_server/base
python3.9-jupyter_server> copying jupyter_server/base/__init__.py -> build/lib/jupyter_server/base
python3.9-jupyter_server> copying jupyter_server/base/zmqhandlers.py -> build/lib/jupyter_server/base
python3.9-jupyter_server> creating build/lib/jupyter_server/services
python3.9-jupyter_server> copying jupyter_server/services/shutdown.py -> build/lib/jupyter_server/services
python3.9-jupyter_server> copying jupyter_server/services/__init__.py -> build/lib/jupyter_server/services
python3.9-jupyter_server> creating build/lib/jupyter_server/gateway
python3.9-jupyter_server> copying jupyter_server/gateway/gateway_client.py -> build/lib/jupyter_server/gateway
python3.9-jupyter_server> copying jupyter_server/gateway/handlers.py -> build/lib/jupyter_server/gateway
python3.9-jupyter_server> copying jupyter_server/gateway/__init__.py -> build/lib/jupyter_server/gateway
python3.9-jupyter_server> copying jupyter_server/gateway/managers.py -> build/lib/jupyter_server/gateway
python3.9-jupyter_server> creating build/lib/jupyter_server/services/kernels
python3.9-jupyter_server> copying jupyter_server/services/kernels/kernelmanager.py -> build/lib/jupyter_server/services/kernels
python3.9-jupyter_server> copying jupyter_server/services/kernels/handlers.py -> build/lib/jupyter_server/services/kernels
python3.9-jupyter_server> copying jupyter_server/services/kernels/__init__.py -> build/lib/jupyter_server/services/kernels
python3.9-jupyter_server> creating build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/largefilemanager.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/handlers.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/__init__.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/filecheckpoints.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/checkpoints.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/filemanager.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/manager.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> copying jupyter_server/services/contents/fileio.py -> build/lib/jupyter_server/services/contents
python3.9-jupyter_server> creating build/lib/jupyter_server/services/config
python3.9-jupyter_server> copying jupyter_server/services/config/handlers.py -> build/lib/jupyter_server/services/config
python3.9-jupyter_server> copying jupyter_server/services/config/__init__.py -> build/lib/jupyter_server/services/config
python3.9-jupyter_server> copying jupyter_server/services/config/manager.py -> build/lib/jupyter_server/services/config
python3.9-jupyter_server> creating build/lib/jupyter_server/services/security
python3.9-jupyter_server> copying jupyter_server/services/security/handlers.py -> build/lib/jupyter_server/services/security
python3.9-jupyter_server> copying jupyter_server/services/security/__init__.py -> build/lib/jupyter_server/services/security
python3.9-jupyter_server> creating build/lib/jupyter_server/services/sessions
python3.9-jupyter_server> copying jupyter_server/services/sessions/sessionmanager.py -> build/lib/jupyter_server/services/sessions
python3.9-jupyter_server> copying jupyter_server/services/sessions/handlers.py -> build/lib/jupyter_server/services/sessions
python3.9-jupyter_server> copying jupyter_server/services/sessions/__init__.py -> build/lib/jupyter_server/services/sessions
python3.9-jupyter_server> creating build/lib/jupyter_server/services/api
python3.9-jupyter_server> copying jupyter_server/services/api/handlers.py -> build/lib/jupyter_server/services/api
python3.9-jupyter_server> copying jupyter_server/services/api/__init__.py -> build/lib/jupyter_server/services/api
python3.9-jupyter_server> creating build/lib/jupyter_server/services/nbconvert
python3.9-jupyter_server> copying jupyter_server/services/nbconvert/handlers.py -> build/lib/jupyter_server/services/nbconvert
python3.9-jupyter_server> copying jupyter_server/services/nbconvert/__init__.py -> build/lib/jupyter_server/services/nbconvert
python3.9-jupyter_server> creating build/lib/jupyter_server/services/kernelspecs
python3.9-jupyter_server> copying jupyter_server/services/kernelspecs/handlers.py -> build/lib/jupyter_server/services/kernelspecs
python3.9-jupyter_server> copying jupyter_server/services/kernelspecs/__init__.py -> build/lib/jupyter_server/services/kernelspecs
python3.9-jupyter_server> running egg_info
python3.9-jupyter_server> writing jupyter_server.egg-info/PKG-INFO
python3.9-jupyter_server> writing dependency_links to jupyter_server.egg-info/dependency_links.txt
python3.9-jupyter_server> writing entry points to jupyter_server.egg-info/entry_points.txt
python3.9-jupyter_server> writing requirements to jupyter_server.egg-info/requires.txt
python3.9-jupyter_server> writing top-level names to jupyter_server.egg-info/top_level.txt
python3.9-jupyter_server> reading manifest file 'jupyter_server.egg-info/SOURCES.txt'
python3.9-jupyter_server> reading manifest template 'MANIFEST.in'
python3.9-jupyter_server> warning: no previously-included files found matching 'docs/#*'
python3.9-jupyter_server> no previously-included directories found matching 'docs/build'
python3.9-jupyter_server> no previously-included directories found matching 'docs/gh-pages'
python3.9-jupyter_server> no previously-included directories found matching 'docs/dist'
python3.9-jupyter_server> warning: no previously-included files matching '*~' found anywhere in distribution
python3.9-jupyter_server> warning: no previously-included files matching '*.pyo' found anywhere in distribution
python3.9-jupyter_server> no previously-included directories found matching '.git'
python3.9-jupyter_server> no previously-included directories found matching '**/.ipynb_checkpoints'
python3.9-jupyter_server> no previously-included directories found matching '**/.pytest_cache'
python3.9-jupyter_server> no previously-included directories found matching '**/.coverage'
python3.9-jupyter_server> no previously-included directories found matching '**/.pytest_cache'
python3.9-jupyter_server> adding license file 'COPYING.md'
python3.9-jupyter_server> writing manifest file 'jupyter_server.egg-info/SOURCES.txt'
python3.9-jupyter_server> copying jupyter_server/py.typed -> build/lib/jupyter_server
python3.9-jupyter_server> creating build/lib/jupyter_server/static
python3.9-jupyter_server> copying jupyter_server/static/favicon.ico -> build/lib/jupyter_server/static
python3.9-jupyter_server> creating build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-busy-1.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-busy-2.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-busy-3.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-file.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-notebook.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon-terminal.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> copying jupyter_server/static/favicons/favicon.ico -> build/lib/jupyter_server/static/favicons
python3.9-jupyter_server> creating build/lib/jupyter_server/static/logo
python3.9-jupyter_server> copying jupyter_server/static/logo/logo.png -> build/lib/jupyter_server/static/logo
python3.9-jupyter_server> creating build/lib/jupyter_server/static/style
python3.9-jupyter_server> copying jupyter_server/static/style/bootstrap-theme.min.css -> build/lib/jupyter_server/static/style
python3.9-jupyter_server> copying jupyter_server/static/style/bootstrap-theme.min.css.map -> build/lib/jupyter_server/static/style
python3.9-jupyter_server> copying jupyter_server/static/style/bootstrap.min.css -> build/lib/jupyter_server/static/style
python3.9-jupyter_server> copying jupyter_server/static/style/bootstrap.min.css.map -> build/lib/jupyter_server/static/style
python3.9-jupyter_server> copying jupyter_server/static/style/index.css -> build/lib/jupyter_server/static/style
python3.9-jupyter_server> creating build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/404.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/browser-open.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/error.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/login.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/logout.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/main.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/page.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/templates/view.html -> build/lib/jupyter_server/templates
python3.9-jupyter_server> copying jupyter_server/i18n/README.md -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/babel_nbui.cfg -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/babel_notebook.cfg -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/nbjs.json -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/nbui.pot -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> copying jupyter_server/i18n/notebook.pot -> build/lib/jupyter_server/i18n
python3.9-jupyter_server> creating build/lib/jupyter_server/i18n/zh_CN
python3.9-jupyter_server> creating build/lib/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying jupyter_server/i18n/zh_CN/LC_MESSAGES/nbui.po -> build/lib/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying jupyter_server/i18n/zh_CN/LC_MESSAGES/notebook.po -> build/lib/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying jupyter_server/services/api/api.yaml -> build/lib/jupyter_server/services/api
python3.9-jupyter_server> /nix/store/w4qpi8d6yxb0c6hj87s1kgjq25h7id6a-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
python3.9-jupyter_server>   warnings.warn(
python3.9-jupyter_server> installing to build/bdist.macosx-10.12-x86_64/wheel
python3.9-jupyter_server> running install
python3.9-jupyter_server> running install_lib
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/transutils.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/traittypes.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/config.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/handler.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/serverextension.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/application.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/utils.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/extension/manager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/extension
python3.9-jupyter_server> copying build/lib/jupyter_server/config_manager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/_version.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/log.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/logout.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/authorizer.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/decorator.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/security.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/utils.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/login.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/auth/__main__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/auth
python3.9-jupyter_server> copying build/lib/jupyter_server/_tz.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/terminal
python3.9-jupyter_server> copying build/lib/jupyter_server/terminal/terminalmanager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/terminal
python3.9-jupyter_server> copying build/lib/jupyter_server/terminal/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/terminal
python3.9-jupyter_server> copying build/lib/jupyter_server/terminal/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/terminal
python3.9-jupyter_server> copying build/lib/jupyter_server/terminal/api_handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/terminal
python3.9-jupyter_server> copying build/lib/jupyter_server/utils.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> copying build/lib/jupyter_server/serverapp.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicon.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-busy-3.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-busy-2.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-busy-1.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-terminal.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-notebook.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> copying build/lib/jupyter_server/static/favicons/favicon-file.ico -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/favicons
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> copying build/lib/jupyter_server/static/style/bootstrap.min.css -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> copying build/lib/jupyter_server/static/style/index.css -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> copying build/lib/jupyter_server/static/style/bootstrap.min.css.map -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> copying build/lib/jupyter_server/static/style/bootstrap-theme.min.css.map -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> copying build/lib/jupyter_server/static/style/bootstrap-theme.min.css -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/style
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/logo
python3.9-jupyter_server> copying build/lib/jupyter_server/static/logo/logo.png -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/static/logo
python3.9-jupyter_server> copying build/lib/jupyter_server/_sysinfo.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/view
python3.9-jupyter_server> copying build/lib/jupyter_server/view/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/view
python3.9-jupyter_server> copying build/lib/jupyter_server/view/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/view
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/files
python3.9-jupyter_server> copying build/lib/jupyter_server/files/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/files
python3.9-jupyter_server> copying build/lib/jupyter_server/files/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/files
python3.9-jupyter_server> copying build/lib/jupyter_server/py.typed -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/page.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/404.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/login.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/browser-open.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/main.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/view.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/logout.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> copying build/lib/jupyter_server/templates/error.html -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/templates
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/nbconvert
python3.9-jupyter_server> copying build/lib/jupyter_server/nbconvert/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/nbconvert
python3.9-jupyter_server> copying build/lib/jupyter_server/nbconvert/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/nbconvert
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/prometheus
python3.9-jupyter_server> copying build/lib/jupyter_server/prometheus/metrics.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/prometheus
python3.9-jupyter_server> copying build/lib/jupyter_server/prometheus/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/prometheus
python3.9-jupyter_server> copying build/lib/jupyter_server/prometheus/log_functions.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/prometheus
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/nbjs.json -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/babel_notebook.cfg -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/notebook.pot -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/babel_nbui.cfg -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n/zh_CN
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/zh_CN/LC_MESSAGES/notebook.po -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/zh_CN/LC_MESSAGES/nbui.po -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n/zh_CN/LC_MESSAGES
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/README.md -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> copying build/lib/jupyter_server/i18n/nbui.pot -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/i18n
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/kernelspecs
python3.9-jupyter_server> copying build/lib/jupyter_server/kernelspecs/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/kernelspecs
python3.9-jupyter_server> copying build/lib/jupyter_server/kernelspecs/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/kernelspecs
python3.9-jupyter_server> copying build/lib/jupyter_server/__main__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/base
python3.9-jupyter_server> copying build/lib/jupyter_server/base/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/base
python3.9-jupyter_server> copying build/lib/jupyter_server/base/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/base
python3.9-jupyter_server> copying build/lib/jupyter_server/base/zmqhandlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/base
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernels
python3.9-jupyter_server> copying build/lib/jupyter_server/services/kernels/kernelmanager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernels
python3.9-jupyter_server> copying build/lib/jupyter_server/services/kernels/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernels
python3.9-jupyter_server> copying build/lib/jupyter_server/services/kernels/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernels
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/largefilemanager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/filecheckpoints.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/checkpoints.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/filemanager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/manager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> copying build/lib/jupyter_server/services/contents/fileio.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/contents
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/config
python3.9-jupyter_server> copying build/lib/jupyter_server/services/config/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/config
python3.9-jupyter_server> copying build/lib/jupyter_server/services/config/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/config
python3.9-jupyter_server> copying build/lib/jupyter_server/services/config/manager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/config
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/security
python3.9-jupyter_server> copying build/lib/jupyter_server/services/security/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/security
python3.9-jupyter_server> copying build/lib/jupyter_server/services/security/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/security
python3.9-jupyter_server> copying build/lib/jupyter_server/services/shutdown.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services
python3.9-jupyter_server> copying build/lib/jupyter_server/services/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/sessions
python3.9-jupyter_server> copying build/lib/jupyter_server/services/sessions/sessionmanager.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/sessions
python3.9-jupyter_server> copying build/lib/jupyter_server/services/sessions/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/sessions
python3.9-jupyter_server> copying build/lib/jupyter_server/services/sessions/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/sessions
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/api
python3.9-jupyter_server> copying build/lib/jupyter_server/services/api/api.yaml -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/api
python3.9-jupyter_server> copying build/lib/jupyter_server/services/api/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/api
python3.9-jupyter_server> copying build/lib/jupyter_server/services/api/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/api
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/nbconvert
python3.9-jupyter_server> copying build/lib/jupyter_server/services/nbconvert/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/nbconvert
python3.9-jupyter_server> copying build/lib/jupyter_server/services/nbconvert/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/nbconvert
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernelspecs
python3.9-jupyter_server> copying build/lib/jupyter_server/services/kernelspecs/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernelspecs
python3.9-jupyter_server> copying build/lib/jupyter_server/services/kernelspecs/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/services/kernelspecs
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/gateway
python3.9-jupyter_server> copying build/lib/jupyter_server/gateway/gateway_client.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/gateway
python3.9-jupyter_server> copying build/lib/jupyter_server/gateway/handlers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/gateway
python3.9-jupyter_server> copying build/lib/jupyter_server/gateway/__init__.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/gateway
python3.9-jupyter_server> copying build/lib/jupyter_server/gateway/managers.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server/gateway
python3.9-jupyter_server> copying build/lib/jupyter_server/pytest_plugin.py -> build/bdist.macosx-10.12-x86_64/wheel/jupyter_server
python3.9-jupyter_server> running install_egg_info
python3.9-jupyter_server> Copying jupyter_server.egg-info to build/bdist.macosx-10.12-x86_64/wheel/jupyter_server-1.17.1-py3.9.egg-info
python3.9-jupyter_server> running install_scripts
python3.9-jupyter_server> adding license file "COPYING.md" (matched pattern "COPYING.md")
python3.9-jupyter_server> creating build/bdist.macosx-10.12-x86_64/wheel/jupyter_server-1.17.1.dist-info/WHEEL
python3.9-jupyter_server> creating 'dist/jupyter_server-1.17.1-py3-none-any.whl' and adding 'build/bdist.macosx-10.12-x86_64/wheel' to it
python3.9-jupyter_server> adding 'jupyter_server/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/__main__.py'
python3.9-jupyter_server> adding 'jupyter_server/_sysinfo.py'
python3.9-jupyter_server> adding 'jupyter_server/_tz.py'
python3.9-jupyter_server> adding 'jupyter_server/_version.py'
python3.9-jupyter_server> adding 'jupyter_server/config_manager.py'
python3.9-jupyter_server> adding 'jupyter_server/log.py'
python3.9-jupyter_server> adding 'jupyter_server/py.typed'
python3.9-jupyter_server> adding 'jupyter_server/pytest_plugin.py'
python3.9-jupyter_server> adding 'jupyter_server/serverapp.py'
python3.9-jupyter_server> adding 'jupyter_server/traittypes.py'
python3.9-jupyter_server> adding 'jupyter_server/transutils.py'
python3.9-jupyter_server> adding 'jupyter_server/utils.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/__main__.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/authorizer.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/decorator.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/login.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/logout.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/security.py'
python3.9-jupyter_server> adding 'jupyter_server/auth/utils.py'
python3.9-jupyter_server> adding 'jupyter_server/base/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/base/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/base/zmqhandlers.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/application.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/config.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/handler.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/manager.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/serverextension.py'
python3.9-jupyter_server> adding 'jupyter_server/extension/utils.py'
python3.9-jupyter_server> adding 'jupyter_server/files/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/files/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/gateway/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/gateway/gateway_client.py'
python3.9-jupyter_server> adding 'jupyter_server/gateway/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/gateway/managers.py'
python3.9-jupyter_server> adding 'jupyter_server/i18n/README.md'
python3.9-jupyter_server> adding 'jupyter_server/i18n/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/i18n/babel_nbui.cfg'
python3.9-jupyter_server> adding 'jupyter_server/i18n/babel_notebook.cfg'
python3.9-jupyter_server> adding 'jupyter_server/i18n/nbjs.json'
python3.9-jupyter_server> adding 'jupyter_server/i18n/nbui.pot'
python3.9-jupyter_server> adding 'jupyter_server/i18n/notebook.pot'
python3.9-jupyter_server> adding 'jupyter_server/i18n/zh_CN/LC_MESSAGES/nbui.po'
python3.9-jupyter_server> adding 'jupyter_server/i18n/zh_CN/LC_MESSAGES/notebook.po'
python3.9-jupyter_server> adding 'jupyter_server/kernelspecs/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/kernelspecs/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/nbconvert/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/nbconvert/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/prometheus/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/prometheus/log_functions.py'
python3.9-jupyter_server> adding 'jupyter_server/prometheus/metrics.py'
python3.9-jupyter_server> adding 'jupyter_server/services/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/shutdown.py'
python3.9-jupyter_server> adding 'jupyter_server/services/api/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/api/api.yaml'
python3.9-jupyter_server> adding 'jupyter_server/services/api/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/config/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/config/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/config/manager.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/checkpoints.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/filecheckpoints.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/fileio.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/filemanager.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/largefilemanager.py'
python3.9-jupyter_server> adding 'jupyter_server/services/contents/manager.py'
python3.9-jupyter_server> adding 'jupyter_server/services/kernels/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/kernels/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/kernels/kernelmanager.py'
python3.9-jupyter_server> adding 'jupyter_server/services/kernelspecs/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/kernelspecs/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/nbconvert/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/nbconvert/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/security/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/security/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/sessions/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/services/sessions/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/services/sessions/sessionmanager.py'
python3.9-jupyter_server> adding 'jupyter_server/static/favicon.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-busy-1.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-busy-2.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-busy-3.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-file.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-notebook.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon-terminal.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/favicons/favicon.ico'
python3.9-jupyter_server> adding 'jupyter_server/static/logo/logo.png'
python3.9-jupyter_server> adding 'jupyter_server/static/style/bootstrap-theme.min.css'
python3.9-jupyter_server> adding 'jupyter_server/static/style/bootstrap-theme.min.css.map'
python3.9-jupyter_server> adding 'jupyter_server/static/style/bootstrap.min.css'
python3.9-jupyter_server> adding 'jupyter_server/static/style/bootstrap.min.css.map'
python3.9-jupyter_server> adding 'jupyter_server/static/style/index.css'
python3.9-jupyter_server> adding 'jupyter_server/templates/404.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/browser-open.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/error.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/login.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/logout.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/main.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/page.html'
python3.9-jupyter_server> adding 'jupyter_server/templates/view.html'
python3.9-jupyter_server> adding 'jupyter_server/terminal/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/terminal/api_handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/terminal/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server/terminal/terminalmanager.py'
python3.9-jupyter_server> adding 'jupyter_server/view/__init__.py'
python3.9-jupyter_server> adding 'jupyter_server/view/handlers.py'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/COPYING.md'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/METADATA'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/WHEEL'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/entry_points.txt'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/top_level.txt'
python3.9-jupyter_server> adding 'jupyter_server-1.17.1.dist-info/RECORD'
python3.9-jupyter_server> removing build/bdist.macosx-10.12-x86_64/wheel
python3.9-jupyter_server> Finished executing setuptoolsBuildPhase
python3.9-jupyter_server> installing
python3.9-jupyter_server> Executing pipInstallPhase
python3.9-jupyter_server> /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1/dist /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1
python3.9-jupyter_server> Processing ./jupyter_server-1.17.1-py3-none-any.whl
python3.9-jupyter_server> Requirement already satisfied: argon2-cffi in /nix/store/xa15h69376s0hrz5gq3lx8rjpjkv0pfz-python3.9-argon2-cffi-21.3.0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (21.3.0)
python3.9-jupyter_server> Requirement already satisfied: jinja2 in /nix/store/gkkmgfqpml6fq8pnw4qg2jmamxy5z51a-python3.9-Jinja2-3.1.2/lib/python3.9/site-packages (from jupyter-server==1.17.1) (3.1.2)
python3.9-jupyter_server> Requirement already satisfied: nbconvert>=6.4.4 in /nix/store/f4fjx357mhmwqjf6qql998msalcb1k19-python3.9-nbconvert-6.5.0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (6.5.0)
python3.9-jupyter_server> Requirement already satisfied: tornado>=6.1.0 in /nix/store/13md1kldxk5f2r3bvdhfxmrij9b7zlgw-python3.9-tornado-6.1/lib/python3.9/site-packages (from jupyter-server==1.17.1) (6.1)
python3.9-jupyter_server> Requirement already satisfied: packaging in /nix/store/6jpxv66hq1wakp51wrmlbgkgw5gs2wkc-python3.9-packaging-21.3/lib/python3.9/site-packages (from jupyter-server==1.17.1) (21.3)
python3.9-jupyter_server> Requirement already satisfied: prometheus-client in /nix/store/m9d8i83rb47x9xdgamdvwimdidqw3bvi-python3.9-prometheus-client-0.14.1/lib/python3.9/site-packages (from jupyter-server==1.17.1) (0.14.1)
python3.9-jupyter_server> Requirement already satisfied: pyzmq>=17 in /nix/store/5bjgb3n0r6vn9khfcf74ymp13vq5spi4-python3.9-pyzmq-23.0.0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (23.0.0)
python3.9-jupyter_server> Requirement already satisfied: Send2Trash in /nix/store/5crryk7n4dlpm2zabikl1knhv9s6fn7q-python3.9-Send2Trash-1.8.1b0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (1.8.1b0)
python3.9-jupyter_server> Requirement already satisfied: anyio<4,>=3.1.0 in /nix/store/kwrm2dfpqjfxccrngagl52546q2kp06m-python3.9-anyio-3.5.0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (3.5.0)
python3.9-jupyter_server> Requirement already satisfied: terminado>=0.8.3 in /nix/store/yky23gx4xzq2ryplvy0kh44lyh63h1c2-python3.9-terminado-0.13.3/lib/python3.9/site-packages (from jupyter-server==1.17.1) (0.13.3)
python3.9-jupyter_server> Requirement already satisfied: traitlets>=5.1 in /nix/store/dfq489aahv2is1978d7gd7jrsxfsr2xa-python3.9-traitlets-5.1.1/lib/python3.9/site-packages (from jupyter-server==1.17.1) (5.1.1)
python3.9-jupyter_server> Requirement already satisfied: jupyter-core>=4.7.0 in /nix/store/ma6a4drvvqas091mbls21nv8ra638wrg-python3.9-jupyter_core-4.9.2/lib/python3.9/site-packages (from jupyter-server==1.17.1) (4.9.2)
python3.9-jupyter_server> Requirement already satisfied: websocket-client in /nix/store/gdv4xah2kla7gjyk1rs53ys2ghampr4b-python3.9-websocket-client-1.3.2/lib/python3.9/site-packages (from jupyter-server==1.17.1) (1.3.2)
python3.9-jupyter_server> Requirement already satisfied: jupyter-client>=6.1.12 in /nix/store/kvkvp6agjpgzj79dlsa5w0p72ar91nb5-python3.9-jupyter_client-7.2.1/lib/python3.9/site-packages (from jupyter-server==1.17.1) (7.2.1)
python3.9-jupyter_server> Requirement already satisfied: nbformat>=5.2.0 in /nix/store/5nqnn2k5j1j53mb7j85ivs2fryxnqf3q-python3.9-nbformat-5.2.0/lib/python3.9/site-packages (from jupyter-server==1.17.1) (5.2.0)
python3.9-jupyter_server> Requirement already satisfied: sniffio>=1.1 in /nix/store/ranxcanbzkgx9zy7csh34961c4nhzmyz-python3.9-sniffio-1.2.0/lib/python3.9/site-packages (from anyio<4,>=3.1.0->jupyter-server==1.17.1) (1.2.0)
python3.9-jupyter_server> Requirement already satisfied: idna>=2.8 in /nix/store/l1vxpwx71q2na5x4y2yjvh1c2lgmsc7w-python3.9-idna-3.3/lib/python3.9/site-packages (from anyio<4,>=3.1.0->jupyter-server==1.17.1) (3.3)
python3.9-jupyter_server> Requirement already satisfied: entrypoints in /nix/store/7yndprdmiw2lagmrjcbnmwiqdcjnh1lh-python3.9-entrypoints-0.4/lib/python3.9/site-packages (from jupyter-client>=6.1.12->jupyter-server==1.17.1) (0.4)
python3.9-jupyter_server> Requirement already satisfied: nest-asyncio>=1.5.4 in /nix/store/ly90qri0rrwqgdakf5raalsjmms0gd8l-python3.9-nest_asyncio-1.5.4/lib/python3.9/site-packages (from jupyter-client>=6.1.12->jupyter-server==1.17.1) (1.5.4)
python3.9-jupyter_server> Requirement already satisfied: python-dateutil>=2.8.2 in /nix/store/5dphh0lgbn0yf0bc452hpkvybk8pqycb-python3.9-python-dateutil-2.8.2/lib/python3.9/site-packages (from jupyter-client>=6.1.12->jupyter-server==1.17.1) (2.8.2)
python3.9-jupyter_server> Requirement already satisfied: mistune<2,>=0.8.1 in /nix/store/13cr70kmwb40cx3ai1lxc711ksszbnvq-python3.9-mistune-0.8.4/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (0.8.4)
python3.9-jupyter_server> Requirement already satisfied: pandocfilters>=1.4.1 in /nix/store/gzf6l64skzqg1xdifcisgxhhbplafg62-python3.9-pandocfilters-1.5.0/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (1.5.0)
python3.9-jupyter_server> Requirement already satisfied: tinycss2 in /nix/store/84lkhb2122byn5ja5brydqsqcw4f9fm4-python3.9-tinycss2-1.1.0/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (1.1.0)
python3.9-jupyter_server> Requirement already satisfied: jupyterlab-pygments in /nix/store/r1vyjcpnrplb52xq0sglv40jzbycbsqv-python3.9-jupyterlab_pygments-0.1.2/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (0.1.2)
python3.9-jupyter_server> Requirement already satisfied: nbclient>=0.5.0 in /nix/store/0sig287z34014k7wl46yyi4y52bp921r-python3.9-nbclient-0.6.3/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (0.6.3)
python3.9-jupyter_server> Requirement already satisfied: beautifulsoup4 in /nix/store/mz9h3cl2s35p0iza6rfj1n707i8ijp8h-python3.9-beautifulsoup4-4.11.1/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (4.11.1)
python3.9-jupyter_server> Requirement already satisfied: bleach in /nix/store/yazss7241rckl2zv9rb4rhzwrxb6wkbq-python3.9-bleach-5.0.0/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (5.0.0)
python3.9-jupyter_server> Requirement already satisfied: MarkupSafe>=2.0 in /nix/store/w44a8hwq05q9abrbdj10cqg1q3h3ifvi-python3.9-markupsafe-2.1.1/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (2.1.1)
python3.9-jupyter_server> Requirement already satisfied: defusedxml in /nix/store/4xh5pvm6acwqb648cw3aj55klq4sv5bm-python3.9-defusedxml-0.7.1/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (0.7.1)
python3.9-jupyter_server> Requirement already satisfied: pygments>=2.4.1 in /nix/store/r0h39sa6vy7zzzdnw6pyz5k3pxilyzmr-python3.9-pygments-2.12.0/lib/python3.9/site-packages (from nbconvert>=6.4.4->jupyter-server==1.17.1) (2.12.0)
python3.9-jupyter_server> Requirement already satisfied: jsonschema!=2.5.0,>=2.4 in /nix/store/zwdm2d0kck3r69fvzvlp6kd1mjjfiljg-python3.9-jsonschema-4.6.1/lib/python3.9/site-packages (from nbformat>=5.2.0->jupyter-server==1.17.1) (4.6.1)
python3.9-jupyter_server> Requirement already satisfied: ptyprocess in /nix/store/sjm4xh6iz1rrj9hkvxajh4zbyig6i8qg-python3.9-ptyprocess-0.7.0/lib/python3.9/site-packages (from terminado>=0.8.3->jupyter-server==1.17.1) (0.7.0)
python3.9-jupyter_server> Requirement already satisfied: argon2-cffi-bindings in /nix/store/55av9w0i8fx7mysbxxbns2bimik45c43-python3.9-argon2-cffi-bindings-21.2.0/lib/python3.9/site-packages (from argon2-cffi->jupyter-server==1.17.1) (21.2.0)
python3.9-jupyter_server> Requirement already satisfied: pyparsing!=3.0.5,>=2.0.2 in /nix/store/x2k6aqf6n6nz4i91wmwkwddni6kipqrc-python3.9-pyparsing-3.0.9/lib/python3.9/site-packages (from packaging->jupyter-server==1.17.1) (3.0.9)
python3.9-jupyter_server> Requirement already satisfied: attrs>=17.4.0 in /nix/store/f7qf5is9bw2jqq06ld660bnbyw3zwpld-python3.9-attrs-21.4.0/lib/python3.9/site-packages (from jsonschema!=2.5.0,>=2.4->nbformat>=5.2.0->jupyter-server==1.17.1) (21.4.0)
python3.9-jupyter_server> Requirement already satisfied: pyrsistent!=0.17.0,!=0.17.1,!=0.17.2,>=0.14.0 in /nix/store/shi0sagx586d2x2k5fcrd2pq0bzshvxc-python3.9-pyrsistent-0.18.1/lib/python3.9/site-packages (from jsonschema!=2.5.0,>=2.4->nbformat>=5.2.0->jupyter-server==1.17.1) (0.18.1)
python3.9-jupyter_server> Requirement already satisfied: six>=1.5 in /nix/store/yirmiiblbw3k371lqvr6x5icivsqjs4n-python3.9-six-1.16.0/lib/python3.9/site-packages (from python-dateutil>=2.8.2->jupyter-client>=6.1.12->jupyter-server==1.17.1) (1.16.0)
python3.9-jupyter_server> Requirement already satisfied: cffi>=1.0.1 in /nix/store/0z25as1mjl892mqwslhj79177z7j5df1-python3.9-cffi-1.15.0/lib/python3.9/site-packages (from argon2-cffi-bindings->argon2-cffi->jupyter-server==1.17.1) (1.15.0)
python3.9-jupyter_server> Requirement already satisfied: soupsieve>1.2 in /nix/store/i0qpgsldinv9g1d6gqhrj9zmkk8z790k-python3.9-soupsieve-2.3.1/lib/python3.9/site-packages (from beautifulsoup4->nbconvert>=6.4.4->jupyter-server==1.17.1) (2.3.1)
python3.9-jupyter_server> Requirement already satisfied: webencodings in /nix/store/ixb77md94j7nbbfn2hhgk4z7y7z49nf4-python3.9-webencodings-0.5.1/lib/python3.9/site-packages (from bleach->nbconvert>=6.4.4->jupyter-server==1.17.1) (0.5.1)
python3.9-jupyter_server> Requirement already satisfied: pycparser in /nix/store/5zg47kqarj96pjn1h0m2wqngr25y2jb5-python3.9-pycparser-2.21/lib/python3.9/site-packages (from cffi>=1.0.1->argon2-cffi-bindings->argon2-cffi->jupyter-server==1.17.1) (2.21)
python3.9-jupyter_server> Installing collected packages: jupyter-server
python3.9-jupyter_server> Successfully installed jupyter-server-1.17.1
python3.9-jupyter_server> /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1
python3.9-jupyter_server> Finished executing pipInstallPhase
python3.9-jupyter_server> post-installation fixup
python3.9-jupyter_server> strip is /nix/store/g1h4ylh7mxinnjkkbb6b0fxyhh89jpff-cctools-binutils-darwin-949.0.1/bin/strip
python3.9-jupyter_server> stripping (with command strip and flags -S) in /nix/store/3r5nbwy24c4p31n39d9ps26kki7n7irh-python3.9-jupyter_server-1.17.1/lib  /nix/store/3r5nbwy24c4p31n39d9ps26kki7n7irh-python3.9-jupyter_server-1.17.1/bin
python3.9-jupyter_server> patching script interpreter paths in /nix/store/3r5nbwy24c4p31n39d9ps26kki7n7irh-python3.9-jupyter_server-1.17.1
python3.9-jupyter_server> Rewriting #!/nix/store/h708i6480kns43mmky00vkiqdnc1lyhk-python3-3.9.13/bin/python3.9 to #!/nix/store/h708i6480kns43mmky00vkiqdnc1lyhk-python3-3.9.13
python3.9-jupyter_server> wrapping `/nix/store/3r5nbwy24c4p31n39d9ps26kki7n7irh-python3.9-jupyter_server-1.17.1/bin/jupyter-server'...
python3.9-jupyter_server> Executing pythonRemoveTestsDir
python3.9-jupyter_server> Finished executing pythonRemoveTestsDir
python3.9-jupyter_server> running install tests
python3.9-jupyter_server> no Makefile or custom installCheckPhase, doing nothing
python3.9-jupyter_server> pythonCatchConflictsPhase
python3.9-jupyter_server> pythonRemoveBinBytecodePhase
python3.9-jupyter_server> pythonImportsCheckPhase
python3.9-jupyter_server> Executing pythonImportsCheckPhase
python3.9-jupyter_server> pytestCheckPhase
python3.9-jupyter_server> Executing pytestCheckPhase
python3.9-jupyter_server> ============================= test session starts ==============================
python3.9-jupyter_server> platform darwin -- Python 3.9.13, pytest-7.1.1, pluggy-1.0.0
python3.9-jupyter_server> rootdir: /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1, configfile: pyproject.toml, testpaths: tests/
python3.9-jupyter_server> plugins: console-scripts-1.3.1, timeout-2.1.0, tornasync-0.6.0.post2, anyio-3.5.0
python3.9-jupyter_server> timeout: 300.0s
python3.9-jupyter_server> timeout method: signal
python3.9-jupyter_server> timeout func_only: False
python3.9-jupyter_server> collected 630 items / 59 deselected / 571 selected
python3.9-jupyter_server> tests/test_config_manager.py .                                           [  0%]
python3.9-jupyter_server> tests/test_files.py ........                                             [  1%]
python3.9-jupyter_server> tests/test_gateway.py .......                                            [  2%]
python3.9-jupyter_server> tests/test_paths.py ......                                               [  3%]
python3.9-jupyter_server> tests/test_serialize.py ..                                               [  4%]
python3.9-jupyter_server> tests/test_serverapp.py .............................................    [ 12%]
python3.9-jupyter_server> tests/test_terminal.py ........                                          [ 13%]
python3.9-jupyter_server> tests/test_traittypes.py ...........                                     [ 15%]
python3.9-jupyter_server> tests/test_utils.py ..........                                           [ 17%]
python3.9-jupyter_server> tests/test_version.py ........                                           [ 18%]
python3.9-jupyter_server> tests/test_view.py ....                                                  [ 19%]
python3.9-jupyter_server> tests/auth/test_authorizer.py .....F.................................... [ 26%]
python3.9-jupyter_server> ....................                                                     [ 30%]
python3.9-jupyter_server> tests/auth/test_login.py .........                                       [ 31%]
python3.9-jupyter_server> tests/auth/test_security.py ....                                         [ 32%]
python3.9-jupyter_server> tests/auth/test_utils.py ............                                    [ 34%]
python3.9-jupyter_server> tests/extension/test_app.py ...............                              [ 37%]
python3.9-jupyter_server> tests/extension/test_config.py .                                         [ 37%]
python3.9-jupyter_server> tests/extension/test_entrypoint.py .                                     [ 37%]
python3.9-jupyter_server> tests/extension/test_handler.py .....                                    [ 38%]
python3.9-jupyter_server> tests/extension/test_launch.py ...                                       [ 38%]
python3.9-jupyter_server> tests/extension/test_manager.py ..........                               [ 40%]
python3.9-jupyter_server> tests/extension/test_serverextension.py .....                            [ 41%]
python3.9-jupyter_server> tests/extension/test_utils.py .                                          [ 41%]
python3.9-jupyter_server> tests/nbconvert/test_handlers.py ......                                  [ 42%]
python3.9-jupyter_server> tests/services/api/test_api.py ..                                        [ 43%]
python3.9-jupyter_server> tests/services/config/test_api.py ...                                    [ 43%]
python3.9-jupyter_server> tests/services/contents/test_api.py .................................... [ 49%]
python3.9-jupyter_server> ........................................................................ [ 62%]
python3.9-jupyter_server> ........................................................................ [ 75%]
python3.9-jupyter_server> ....................                                                     [ 78%]
python3.9-jupyter_server> tests/services/contents/test_config.py .....                             [ 79%]
python3.9-jupyter_server> tests/services/contents/test_fileio.py ...                               [ 80%]
python3.9-jupyter_server> tests/services/contents/test_largefilemanager.py ..............          [ 82%]
python3.9-jupyter_server> tests/services/contents/test_manager.py ................................ [ 88%]
python3.9-jupyter_server> ....................................                                     [ 94%]
python3.9-jupyter_server> tests/services/kernels/test_config.py ..                                 [ 94%]
python3.9-jupyter_server> tests/services/kernels/test_cull.py .                                    [ 94%]
python3.9-jupyter_server> tests/services/kernelspecs/test_api.py ......                            [ 95%]
python3.9-jupyter_server> tests/services/nbconvert/test_api.py .                                   [ 96%]
python3.9-jupyter_server> tests/services/sessions/test_manager.py ...............                  [ 98%]
python3.9-jupyter_server> tests/unix_sockets/test_api.py ..                                        [ 99%]
python3.9-jupyter_server> tests/unix_sockets/test_serverapp_integration.py sssss                   [100%]
python3.9-jupyter_server> =================================== FAILURES ===================================
python3.9-jupyter_server> ______ test_authorized_requests[True-DELETE-/api/contents/{nbpath}-None] _______
python3.9-jupyter_server> request = <FixtureRequest for <Function test_authorized_requests[True-DELETE-/api/contents/{nbpath}-None]>>
python3.9-jupyter_server> io_loop = <tornado.platform.asyncio.AsyncIOLoop object at 0x10fc4f790>
python3.9-jupyter_server> send_request = <function send_request.<locals>._ at 0x10fca89d0>
python3.9-jupyter_server> tmp_path = PosixPath('/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5')
python3.9-jupyter_server> jp_serverapp = <jupyter_server.serverapp.ServerApp object at 0x10fccc220>
python3.9-jupyter_server> method = 'DELETE', url = '/api/contents/dir_for_testing/nb_for_testing.ipynb'
python3.9-jupyter_server> body = None, allowed = True
python3.9-jupyter_server>     @pytest.mark.parametrize("method, url, body", HTTP_REQUESTS_PARAMETRIZED)
python3.9-jupyter_server>     @pytest.mark.parametrize("allowed", (True, False))
python3.9-jupyter_server>     async def test_authorized_requests(
python3.9-jupyter_server>         request,
python3.9-jupyter_server>         io_loop,
python3.9-jupyter_server>         send_request,
python3.9-jupyter_server>         tmp_path,
python3.9-jupyter_server>         jp_serverapp,
python3.9-jupyter_server>         method,
python3.9-jupyter_server>         url,
python3.9-jupyter_server>         body,
python3.9-jupyter_server>         allowed,
python3.9-jupyter_server>     ):
python3.9-jupyter_server>         # Setup stuff for the Contents API
python3.9-jupyter_server>         # Add a notebook on disk
python3.9-jupyter_server>         contents_dir = tmp_path / jp_serverapp.root_dir
python3.9-jupyter_server>         p = contents_dir / "dir_for_testing"
python3.9-jupyter_server>         p.mkdir(parents=True, exist_ok=True)
python3.9-jupyter_server>         # Create a notebook
python3.9-jupyter_server>         nb = writes(new_notebook(), version=4)
python3.9-jupyter_server>         nbname = p.joinpath("nb_for_testing.ipynb")
python3.9-jupyter_server>         nbname.write_text(nb, encoding="utf-8")
python3.9-jupyter_server>         # Setup
python3.9-jupyter_server>         nbpath = "dir_for_testing/nb_for_testing.ipynb"
python3.9-jupyter_server>         kernelspec = NATIVE_KERNEL_NAME
python3.9-jupyter_server>         km = jp_serverapp.kernel_manager
python3.9-jupyter_server>         if "session" in url:
python3.9-jupyter_server>             request.addfinalizer(lambda: io_loop.run_sync(km.shutdown_all))
python3.9-jupyter_server>             session_model = await jp_serverapp.session_manager.create_session(path="foo")
python3.9-jupyter_server>             session_id = session_model["id"]
python3.9-jupyter_server>         if "kernel" in url:
python3.9-jupyter_server>             request.addfinalizer(lambda: io_loop.run_sync(km.shutdown_all))
python3.9-jupyter_server>             kernel_id = await km.start_kernel()
python3.9-jupyter_server>             kernel = km.get_kernel(kernel_id)
python3.9-jupyter_server>             # kernels take a moment to be ready
python3.9-jupyter_server>             # wait for it to respond
python3.9-jupyter_server>             kc = kernel.client()
python3.9-jupyter_server>             kc.start_channels()
python3.9-jupyter_server>             await kc.wait_for_ready()
python3.9-jupyter_server>             kc.stop_channels()
python3.9-jupyter_server>         if "terminal" in url:
python3.9-jupyter_server>             term_manager = jp_serverapp.web_app.settings["terminal_manager"]
python3.9-jupyter_server>             request.addfinalizer(lambda: io_loop.run_sync(term_manager.terminate_all))
python3.9-jupyter_server>             term_model = term_manager.create()
python3.9-jupyter_server>             term_name = term_model["name"]
python3.9-jupyter_server>         url = url.format(**locals())
python3.9-jupyter_server>         if allowed:
python3.9-jupyter_server>             # Create a server with full permissions
python3.9-jupyter_server>             permissions = {
python3.9-jupyter_server>                 "actions": ["read", "write", "execute"],
python3.9-jupyter_server>                 "resources": [
python3.9-jupyter_server>                     "contents",
python3.9-jupyter_server>                     "kernels",
python3.9-jupyter_server>                     "kernelspecs",
python3.9-jupyter_server>                     "nbconvert",
python3.9-jupyter_server>                     "sessions",
python3.9-jupyter_server>                     "api",
python3.9-jupyter_server>                     "config",
python3.9-jupyter_server>                     "csp",
python3.9-jupyter_server>                     "server",
python3.9-jupyter_server>                     "terminals",
python3.9-jupyter_server>                 ],
python3.9-jupyter_server>             }
python3.9-jupyter_server>             expected_codes = {200, 201, 204, None}  # Websockets don't return a code
python3.9-jupyter_server>         else:
python3.9-jupyter_server>             permissions = {"actions": [], "resources": []}
python3.9-jupyter_server>             expected_codes = {403}
python3.9-jupyter_server>         jp_serverapp.authorizer.permissions = permissions
python3.9-jupyter_server>         code = await send_request(url, body=body, method=method)
python3.9-jupyter_server> >       assert code in expected_codes
python3.9-jupyter_server> E       assert 500 in {200, 201, None, 204}
python3.9-jupyter_server> tests/auth/test_authorizer.py:276: AssertionError
python3.9-jupyter_server> ---------------------------- Captured stderr setup -----------------------------
python3.9-jupyter_server> [D 2022-07-09 06:00:09.045 ServerApp] Config changed: {'ServerApp': {'authorizer_class': <class 'tests.auth.test_authorizer.AuthorizerforTesting'>}, 'NotebookNotary': {'db_file': ':memory:'}}
python3.9-jupyter_server> ------------------------------ Captured log setup ------------------------------
python3.9-jupyter_server> DEBUG    asyncio:selector_events.py:54 Using selector: KqueueSelector
python3.9-jupyter_server> DEBUG    ServerApp:application.py:174 Searching ['/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1', '/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/config', '/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/env/etc/jupyter', '/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/etc/jupyter'] for config files
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/etc/jupyter
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/env/etc/jupyter
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/config
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_server_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/etc/jupyter
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_server_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/env/etc/jupyter
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_server_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/config
python3.9-jupyter_server> DEBUG    ServerApp:application.py:731 Looking for jupyter_server_config in /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1
python3.9-jupyter_server> DEBUG    traitlets:config_manager.py:93 Paths used for configuration of jupyter_server_config:
python3.9-jupyter_server>       /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/etc/jupyter/jupyter_server_config.json
python3.9-jupyter_server> DEBUG    traitlets:config_manager.py:93 Paths used for configuration of jupyter_server_config:
python3.9-jupyter_server>       /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/env/etc/jupyter/jupyter_server_config.json
python3.9-jupyter_server> DEBUG    traitlets:config_manager.py:93 Paths used for configuration of jupyter_server_config:
python3.9-jupyter_server>       /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/config/jupyter_server_config.json
python3.9-jupyter_server> DEBUG    traitlets:config_manager.py:93 Paths used for configuration of jupyter_server_config:
python3.9-jupyter_server>       /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1/jupyter_server_config.json
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2726 Serving notebooks from local directory: /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/root_dir
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2726 Jupyter Server 1.17.1 is running at:
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2726 http://localhost:50176/a%40b/?token=...
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2726  or http://127.0.0.1:50176/a%40b/?token=...
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2727 Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
python3.9-jupyter_server> ----------------------------- Captured stdout call -----------------------------
python3.9-jupyter_server> 500 /api/contents/dir_for_testing/nb_for_testing.ipynb {'body': None, 'method': 'DELETE'}
python3.9-jupyter_server> ------------------------------ Captured log call -------------------------------
python3.9-jupyter_server> DEBUG    ServerApp:login.py:211 Accepting token-authenticated connection from 127.0.0.1
python3.9-jupyter_server> WARNING  ServerApp:handlers.py:274 delete /dir_for_testing/nb_for_testing.ipynb
python3.9-jupyter_server> DEBUG    ServerApp:filemanager.py:510 Sending /private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/pytest-of-smancill/pytest-0/test_authorized_requests_True_5/root_dir/dir_for_testing/nb_for_testing.ipynb to trash
python3.9-jupyter_server> ERROR    ServerApp:web.py:1789 Uncaught exception DELETE /a%40b/api/contents/dir_for_testing/nb_for_testing.ipynb (127.0.0.1)
python3.9-jupyter_server> HTTPServerRequest(protocol='http', host='127.0.0.1:50176', method='DELETE', uri='/a%40b/api/contents/dir_for_testing/nb_for_testing.ipynb', version='HTTP/1.1', remote_ip='127.0.0.1')
python3.9-jupyter_server> Traceback (most recent call last):
python3.9-jupyter_server>   File "/nix/store/13md1kldxk5f2r3bvdhfxmrij9b7zlgw-python3.9-tornado-6.1/lib/python3.9/site-packages/tornado/web.py", line 1704, in _execute
python3.9-jupyter_server>     result = await result
python3.9-jupyter_server>   File "/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1/jupyter_server/services/contents/handlers.py", line 275, in delete
python3.9-jupyter_server>     await ensure_async(cm.delete(path))
python3.9-jupyter_server>   File "/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1/jupyter_server/services/contents/manager.py", line 417, in delete
python3.9-jupyter_server>     self.delete_file(path)
python3.9-jupyter_server>   File "/private/tmp/nix-build-python3.9-jupyter_server-1.17.1.drv-0/jupyter_server-1.17.1/jupyter_server/services/contents/filemanager.py", line 511, in delete_file
python3.9-jupyter_server>     send2trash(os_path)
python3.9-jupyter_server>   File "/nix/store/5crryk7n4dlpm2zabikl1knhv9s6fn7q-python3.9-Send2Trash-1.8.1b0/lib/python3.9/site-packages/send2trash/plat_osx_ctypes.py", line 53, in send2trash
python3.9-jupyter_server>     check_op_result(op_result)
python3.9-jupyter_server>   File "/nix/store/5crryk7n4dlpm2zabikl1knhv9s6fn7q-python3.9-Send2Trash-1.8.1b0/lib/python3.9/site-packages/send2trash/plat_osx_ctypes.py", line 40, in check_op_result
python3.9-jupyter_server>     raise OSError(msg)
python3.9-jupyter_server> OSError: Insufficient access privileges for operation
python3.9-jupyter_server> WARNING  ServerApp:handlers.py:649 Unhandled error
python3.9-jupyter_server> ERROR    ServerApp:log.py:58 {
python3.9-jupyter_server>   "Host": "127.0.0.1:50176",
python3.9-jupyter_server>   "User-Agent": "Tornado/6.1"
python3.9-jupyter_server> }
python3.9-jupyter_server> ERROR    ServerApp:log.py:59 500 DELETE /a%40b/api/contents/dir_for_testing/nb_for_testing.ipynb (127.0.0.1) 188.52ms referer=None
python3.9-jupyter_server> ---------------------------- Captured log teardown -----------------------------
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2514 Shutting down 0 extensions
python3.9-jupyter_server> INFO     ServerApp:serverapp.py:2503 Shutting down 0 terminals
python3.9-jupyter_server> ============================= slowest 10 durations =============================
python3.9-jupyter_server> 12.13s call     tests/test_terminal.py::test_culling
python3.9-jupyter_server> 5.03s call     tests/test_terminal.py::test_terminal_create_with_cwd
python3.9-jupyter_server> 5.03s call     tests/test_terminal.py::test_terminal_create_with_relative_cwd
python3.9-jupyter_server> 5.03s call     tests/test_terminal.py::test_terminal_create_with_bad_cwd
python3.9-jupyter_server> 3.12s call     tests/services/sessions/test_manager.py::test_pending_kernel
python3.9-jupyter_server> 1.86s call     tests/extension/test_serverextension.py::test_help_output
python3.9-jupyter_server> 1.76s call     tests/auth/test_authorizer.py::test_authorized_requests[True-GET-/api/kernels-None]
python3.9-jupyter_server> 1.62s call     tests/auth/test_authorizer.py::test_authorized_requests[True-POST-/api/kernels/{kernel_id}/restart-None]
python3.9-jupyter_server> 1.54s call     tests/auth/test_authorizer.py::test_authorized_requests[True-GET-/api/kernels/{kernel_id}-None]
python3.9-jupyter_server> 1.53s call     tests/auth/test_authorizer.py::test_authorized_requests[True-POST-/api/kernels/{kernel_id}/interrupt-None]
python3.9-jupyter_server> =========================== short test summary info ============================
python3.9-jupyter_server> SKIPPED [5] tests/conftest.py:36: Skipping this test because it's marked 'integration_test'. Run integration tests using the `--integration_tests` flag.
python3.9-jupyter_server> FAILED tests/auth/test_authorizer.py::test_authorized_requests[True-DELETE-/api/contents/{nbpath}-None]
python3.9-jupyter_server> ===== 1 failed, 565 passed, 5 skipped, 59 deselected in 104.16s (0:01:44) ======
error: builder for '/nix/store/gmpm6mqlbwigijnwz8zpcs7ghbnr22rm-python3.9-jupyter_server-1.17.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/0jcdbp51qxm4v5rvq5ahb79d0sibh1d8-python3.9-jupyterlab_server-2.12.0.drv' failed to build
```
