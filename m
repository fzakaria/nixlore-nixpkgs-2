From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-jupyter: init at 0.22.0
Date: Mon, 03 Oct 2022 14:26:27 +0000
Message-ID: <193735.c1265526435@nixpkgs.nixlore.dev>
In-Reply-To: <193735@nixpkgs.nixlore.dev>
References: <193735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193735#issuecomment-1265526435
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 193735` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  61 packages failed to build:

- manim
- python310Packages.dalle-mini
- python310Packages.elegy
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyter_server
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python310Packages.nbclassic
- python310Packages.nbdime
- python310Packages.notebook-shim
- python310Packages.pymc
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- spyder (python310Packages.spyder)
- python39Packages.batchspawner
- python39Packages.dalle-mini
- python39Packages.dockerspawner
- python39Packages.elegy
- python39Packages.jupyter-lsp
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mkdocs-jupyter
- python39Packages.modeled
- python39Packages.nbclassic
- python39Packages.nbdime
- python39Packages.notebook-shim
- python39Packages.oauthenticator
- python39Packages.pymc
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra
- python39Packages.robotframework-tools
- python39Packages.spyder
- wolfram-notebook

  64 packages built:

- jupyter
- opsdroid
- python310Packages.Nikola
- python310Packages.Pweave
- python310Packages.ansible-kernel
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.batchspawner
- python310Packages.datashader
- python310Packages.dockerspawner
- python310Packages.einops
- python310Packages.folium
- python310Packages.jupyter
- python310Packages.jupyter-sphinx
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterlab_launcher
- python310Packages.livelossplot
- python310Packages.nbconflux
- python310Packages.nbconvert
- python310Packages.nbsmoke
- python310Packages.nbsphinx
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.osmnx
- python310Packages.phik
- python310Packages.pymoo
- python310Packages.treex
- python310Packages.vega
- python310Packages.xarray-einstats
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.arviz
- python39Packages.augmax
- python39Packages.datashader
- python39Packages.einops
- python39Packages.folium
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterlab_launcher
- python39Packages.livelossplot
- python39Packages.moretools
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.osmnx
- python39Packages.phik
- python39Packages.pymoo
- python39Packages.treex
- python39Packages.vega
- python39Packages.xarray-einstats
- python39Packages.zetup
- quarto
- sage
- sageWithDoc

---

`python3.10-openapi-core-0.14.2` and `python3.9-openapi-core` fails to build because:
```
ImportError: cannot import name 'default_handlers' from 'openapi_spec_validator' (/nix/store/0bs3fp7zl8f9pgzzfxfiy4xfpkpqz817-python3.10-openapi-spec-validator-0.5.1/lib/python3.10/site-packages/openapi_spec_validator/__init__.py)
```
Edit: https://github.com/NixOS/nixpkgs/pull/194236 proposes a fix.

---

`python3.10-ecos-2.0.10` and `python3.9-ecos-2.0.10` fails to build because:
```
>   File "/build/source/src/test_interface_bb.py", line 10, in <module>
>     G = sp.csc_matrix( (array([2.0, 3.0, -1.0, 1.0, 4.0, -1.0]),
> NameError: name 'array' is not defined
```
Edit: https://github.com/embotech/ecos-python/pull/40 proposes an upstream fix. https://github.com/NixOS/nixpkgs/pull/194244 proposes a fix.

---

`python3.10-wandb-0.12.21` and `python3.9-wandb-0.12.21` fails to build  because:
```
> ERROR: Could not find a version that satisfies the requirement protobuf<4.0dev,>=3.12.0 (from wandb) (from versions: none)
> ERROR: No matching distribution found for protobuf<4.0dev,>=3.12.0
```
These 3 bugs are also present on master.
