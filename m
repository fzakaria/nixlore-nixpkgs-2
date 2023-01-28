From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailmanPackages.web does not build
Date: Sat, 28 Jan 2023 12:37:45 +0000
Message-ID: <213150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213150
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

$ nix build --verbose .#pkgs.mailmanPackages.web

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/835inbwwlclg8x7jdyiwbchlprajz737-Flask-SQLAlchemy-3.0.2.tar.gz
source root is Flask-SQLAlchemy-3.0.2
setting SOURCE_DATE_EPOCH to timestamp 1665755730 of file Flask-SQLAlchemy-3.0.2/PKG-INFO
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing pipBuildPhase
Creating a wheel...
[33mWARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.[0m[33m
[0mProcessing /build/Flask-SQLAlchemy-3.0.2
  Running command Preparing metadata (pyproject.toml)
  Preparing metadata (pyproject.toml) ... [?25l[?25hdone
Building wheels for collected packages: Flask-SQLAlchemy
  Running command Building wheel for Flask-SQLAlchemy (pyproject.toml)
   - Adding flask_sqlalchemy/__init__.py
   - Adding flask_sqlalchemy/cli.py
   - Adding flask_sqlalchemy/extension.py
   - Adding flask_sqlalchemy/model.py
   - Adding flask_sqlalchemy/pagination.py
   - Adding flask_sqlalchemy/py.typed
   - Adding flask_sqlalchemy/query.py
   - Adding flask_sqlalchemy/record_queries.py
   - Adding flask_sqlalchemy/session.py
   - Adding flask_sqlalchemy/track_modifications.py
   - Adding Flask_SQLAlchemy-3.0.2.dist-info/METADATA
   - Adding Flask_SQLAlchemy-3.0.2.dist-info/WHEEL
   - Adding Flask_SQLAlchemy-3.0.2.dist-info/licenses/LICENSE.rst
  Building wheel for Flask-SQLAlchemy (pyproject.toml) ... [?25l[?25hdone
  Created wheel for Flask-SQLAlchemy: filename=Flask_SQLAlchemy-3.0.2-py3-none-any.whl size=24117 sha256=feaeef0777d7e1fdb6f34e8165c1a897d17c6750c6f6f45b6342f9c04f4f166f
  Stored in directory: /build/pip-ephem-wheel-cache-vhi_3egq/wheels/da/2e/57/f238ab748c85edefea606763c7148d31e673a221139c63b03f
Successfully built Flask-SQLAlchemy
Finished creating a wheel...
Finished executing pipBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/Flask-SQLAlchemy-3.0.2/dist /build/Flask-SQLAlchemy-3.0.2
Processing ./Flask_SQLAlchemy-3.0.2-py3-none-any.whl
[31mERROR: Could not find a version that satisfies the requirement SQLAlchemy>=1.4.18 (from flask-sqlalchemy) (from versions: none)[0m[31m
[0m[31mERROR: No matching distribution found for SQLAlchemy>=1.4.18[0m[31m
[0m
```

### Additional context
The interesting thing is that I can build the flask-sqlalchemy package just fine:

```
nix build --verbose .#pkgs.python310Packages.flask-sqlalchemy 
~/src/nixpkgs $ 
```

### Notify maintainers
@qyliss @m1cr0man

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 23.05 (Stoat), 23.05.20230128.de8562b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213150
