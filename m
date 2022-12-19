From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etesync-dav's dependencies fail to build
Date: Mon, 19 Dec 2022 12:03:03 +0000
Message-ID: <206852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206852
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.etesync-dav` to `environment.systemPackages`
2. Run `sudo nixos-rebuild switch`

### Build log
```
❯ sudo nixos-rebuild switch
building the system configuration...
error: builder for '/nix/store/g6v5bgpb1j565mkany51gppfcb7pqmkj-python3.10-flask-2.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /build/Flask-2.2.2/dist /build/Flask-2.2.2
       > Processing ./Flask-2.2.2-py3-none-any.whl
       > Requirement already satisfied: itsdangerous>=2.0 in /nix/store/ylz14cacaz0mz883q2q2lgj0b1jhvqm1-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (2.1.2)
       > Requirement already satisfied: Jinja2>=3.0 in /nix/store/azj7a71ikmypn3irk7al6x1w8097m50j-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (3.1.2)
       > Requirement already satisfied: click>=8.0 in /nix/store/63929aqsq4dn0c007gnlsv4zqi5wqwh2-python3.10-click-8.1.3/lib/python3.10/site-packages (from Flask==2.2.2) (8.1.3)
       > ERROR: Could not find a version that satisfies the requirement Werkzeug>=2.2.2 (from flask) (from versions: none)
       > ERROR: No matching distribution found for Werkzeug>=2.2.2
       >
       For full logs, run 'nix log /nix/store/g6v5bgpb1j565mkany51gppfcb7pqmkj-python3.10-flask-2.2.2.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-python3.10-etebase-0.31.5.drv-0/source/target/release/deps': Directory not empty
error: 1 dependencies of derivation '/nix/store/6f1x5bgj4yzhv833frl8i717i92yaf5k-etesync-dav-0.32.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g2h47df7702b23vgyljzsrpi6i82hb4v-etesync-dav-0.32.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xs7ggvajwly7ahg398vbsmm3r5vra0h-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6dsl4airsfzxxqxagchsm8nj318b0lgp-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8j4vdfdaf2dqhwh3nmag6h1vj5fk98pl-nixos-system-frigg-22.11.20221216.9d692a7.drv' failed to build
```
```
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/r9hbdbcxnd17my8nfx2micmhk5prxdpx-Flask-2.2.2.tar.gz
source root is Flask-2.2.2
setting SOURCE_DATE_EPOCH to timestamp 1660001166 of file Flask-2.2.2/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/flask
copying src/flask/__init__.py -> build/lib/flask
copying src/flask/__main__.py -> build/lib/flask
copying src/flask/app.py -> build/lib/flask
copying src/flask/blueprints.py -> build/lib/flask
copying src/flask/cli.py -> build/lib/flask
copying src/flask/config.py -> build/lib/flask
copying src/flask/ctx.py -> build/lib/flask
copying src/flask/debughelpers.py -> build/lib/flask
copying src/flask/globals.py -> build/lib/flask
copying src/flask/helpers.py -> build/lib/flask
copying src/flask/logging.py -> build/lib/flask
copying src/flask/scaffold.py -> build/lib/flask
copying src/flask/sessions.py -> build/lib/flask
copying src/flask/signals.py -> build/lib/flask
copying src/flask/templating.py -> build/lib/flask
copying src/flask/testing.py -> build/lib/flask
copying src/flask/typing.py -> build/lib/flask
copying src/flask/views.py -> build/lib/flask
copying src/flask/wrappers.py -> build/lib/flask
creating build/lib/flask/json
copying src/flask/json/__init__.py -> build/lib/flask/json
copying src/flask/json/provider.py -> build/lib/flask/json
copying src/flask/json/tag.py -> build/lib/flask/json
running egg_info
writing src/Flask.egg-info/PKG-INFO
writing dependency_links to src/Flask.egg-info/dependency_links.txt
writing entry points to src/Flask.egg-info/entry_points.txt
writing requirements to src/Flask.egg-info/requires.txt
writing top-level names to src/Flask.egg-info/top_level.txt
reading manifest file 'src/Flask.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/_build'
warning: no previously-included files matching '*.pyc' found anywhere in distribution
adding license file 'LICENSE.rst'
writing manifest file 'src/Flask.egg-info/SOURCES.txt'
copying src/flask/py.typed -> build/lib/flask
/nix/store/vs7cxr6m9lcbwh9x7w7czrf32rl8xf82-python3.10-setuptools-65.3.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/__init__.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/__main__.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/app.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/blueprints.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/cli.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/config.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/ctx.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/debughelpers.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/globals.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/helpers.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/logging.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/scaffold.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/sessions.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/signals.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/templating.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/testing.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/typing.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/views.py -> build/bdist.linux-x86_64/wheel/flask
copying build/lib/flask/wrappers.py -> build/bdist.linux-x86_64/wheel/flask
creating build/bdist.linux-x86_64/wheel/flask/json
copying build/lib/flask/json/__init__.py -> build/bdist.linux-x86_64/wheel/flask/json
copying build/lib/flask/json/provider.py -> build/bdist.linux-x86_64/wheel/flask/json
copying build/lib/flask/json/tag.py -> build/bdist.linux-x86_64/wheel/flask/json
copying build/lib/flask/py.typed -> build/bdist.linux-x86_64/wheel/flask
running install_egg_info
Copying src/Flask.egg-info to build/bdist.linux-x86_64/wheel/Flask-2.2.2-py3.10.egg-info
running install_scripts
adding license file "LICENSE.rst" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/Flask-2.2.2.dist-info/WHEEL
creating 'dist/Flask-2.2.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'flask/__init__.py'
adding 'flask/__main__.py'
adding 'flask/app.py'
adding 'flask/blueprints.py'
adding 'flask/cli.py'
adding 'flask/config.py'
adding 'flask/ctx.py'
adding 'flask/debughelpers.py'
adding 'flask/globals.py'
adding 'flask/helpers.py'
adding 'flask/logging.py'
adding 'flask/py.typed'
adding 'flask/scaffold.py'
adding 'flask/sessions.py'
adding 'flask/signals.py'
adding 'flask/templating.py'
adding 'flask/testing.py'
adding 'flask/typing.py'
adding 'flask/views.py'
adding 'flask/wrappers.py'
adding 'flask/json/__init__.py'
adding 'flask/json/provider.py'
adding 'flask/json/tag.py'
adding 'Flask-2.2.2.dist-info/LICENSE.rst'
adding 'Flask-2.2.2.dist-info/METADATA'
adding 'Flask-2.2.2.dist-info/WHEEL'
adding 'Flask-2.2.2.dist-info/entry_points.txt'
adding 'Flask-2.2.2.dist-info/top_level.txt'
adding 'Flask-2.2.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/Flask-2.2.2/dist /build/Flask-2.2.2
Processing ./Flask-2.2.2-py3-none-any.whl
Requirement already satisfied: itsdangerous>=2.0 in /nix/store/ylz14cacaz0mz883q2q2lgj0b1jhvqm1-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (2.1.2)
Requirement already satisfied: Jinja2>=3.0 in /nix/store/azj7a71ikmypn3irk7al6x1w8097m50j-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (3.1.2)
Requirement already satisfied: click>=8.0 in /nix/store/63929aqsq4dn0c007gnlsv4zqi5wqwh2-python3.10-click-8.1.3/lib/python3.10/site-packages (from Flask==2.2.2) (8.1.3)
[31mERROR: Could not find a version that satisfies the requirement Werkzeug>=2.2.2 (from flask) (from versions: none)[0m[31m
[0m[31mERROR: No matching distribution found for Werkzeug>=2.2.2[0m[31m
[0m
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@thyol @Valodim @schmittlauch

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 22.11 (Raccoon), 22.11.20221209.e8ec26f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(dschridde): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206852
