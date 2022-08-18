From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Thu, 18 Aug 2022 13:35:33 +0000
Message-ID: <186703.c1219501445@nixpkgs.nixlore.dev>
In-Reply-To: <186703@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#issuecomment-1219501445
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of  `nixpkgs-review pr 186703` run on x86_64-linux

4 packages failed to build:
* python39Packages.jupyterlab
* python39Packages.jupyterlab-git
* python39Packages.jupyterlab-lsp
* python39Packages.jupytext

9 packages built:
* manim
* python310Packages.jupyterlab
* python310Packages.jupyterlab-git
* python310Packages.jupyterlab-lsp
* python310Packages.jupytext
* python310Packages.nbclassic
* python310Packages.notebook-shim
* python39Packages.nbclassic
* python39Packages.notebook-shim

nix log /nix/store/gx97h2k4rdyd7jb7yj1mh5bk85gxs3cz-python3.9-jupyterlab_server-2.15.0.drv (build failure)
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
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/jkw7pif6r27bbr3rjg7wzaq0v58cldm2-jupyterlab_server-2.15.0.tar.gz
source root is jupyterlab_server-2.15.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file jupyterlab_server-2.15.0/tests/translations/jupyterlab-some-package/setup.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
substituteStream(): WARNING: pattern '--cov jupyterlab_server --cov-report term-missing --cov-report term:skip-covered' doesn't match anything in file 'pyproject.toml'
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo,>
Processing /build/jupyterlab_server-2.15.0
  Running command Preparing metadata (pyproject.toml)
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: jupyterlab_server
  Running command Building wheel for jupyterlab_server (pyproject.toml)
  Building wheel for jupyterlab_server (pyproject.toml) ... done
  Created wheel for jupyterlab_server: filename=jupyterlab_server-2.15.0-py3-none-any.whl size=54080 sha256=b08ddaa7f8415c41cfce74313dfc1cbd435dd389a16d9252d85c0c8f141090ff
  Stored in directory: /build/pip-ephem-wheel-cache-yj1av9rv/wheels/ea/50/d0/bb312eac99e64e2f2443d5b29455912f4555a3bb2cd18bb678
Successfully built jupyterlab_server
Finished creating a wheel...
Finished executing pipBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/jupyterlab_server-2.15.0/dist /build/jupyterlab_server-2.15.0
Processing ./jupyterlab_server-2.15.0-py3-none-any.whl
Requirement already satisfied: json5 in /nix/store/07ywxkyqpvad1vpdg9a84ipv6xm5gqjv-python3.9-pyjson5-0.8.5/lib/python3.9/site-packages (from jupyterlab-server==2.15.0) (0.8.5)
ERROR: Could not find a version that satisfies the requirement importlib-metadata>=3.6; python_version < "3.10" (from jupyterlab-server) (from versions: none)
ERROR: No matching distribution found for importlib-metadata>=3.6; python_version < "3.10"
```
