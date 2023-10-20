From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Fri, 20 Oct 2023 22:17:38 +0000
Message-ID: <160346.c1773461355@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1773461355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use custom component and started to implement this in https://github.com/SuperSandro2000/nixpkgs/commit/da77c8f86b98039ffa39894127656f0281dd80da and https://github.com/SuperSandro2000/nixpkgs/commit/c1d428024bb34f41354a05ddc94831f2713988f0

Edit: Packaging a component with requirements and that looks like:
```
govee_lan> Checking manifests /nix/store/dq8wl4vnxf5yk184ps9vx2hzws4qhzdz-python3.11-govee_lan-1.0.0/custom_components/govee_lan/manifest.json
govee_lan> /nix/store/plx025b5yj2dvslrgskn7snfgprysgvk-check_requirements.py:4: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
govee_lan>   import pkg_resources
govee_lan> Traceback (most recent call last):
govee_lan>   File "/nix/store/plx025b5yj2dvslrgskn7snfgprysgvk-check_requirements.py", line 18, in <module>
govee_lan>     check_requirements(manifest_file)
govee_lan>   File "/nix/store/plx025b5yj2dvslrgskn7snfgprysgvk-check_requirements.py", line 12, in check_requirements
govee_lan>     pkg_resources.require(requirements)
govee_lan>   File "/nix/store/krjrrcvwg0ap3dxx7iz4dc7n2j84fy1p-python3.11-setuptools-68.0.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 968, in require
govee_lan>     needed = self.resolve(parse_requirements(requirements))
govee_lan>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
govee_lan>   File "/nix/store/krjrrcvwg0ap3dxx7iz4dc7n2j84fy1p-python3.11-setuptools-68.0.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 829, in resolve
govee_lan>     dist = self._resolve_dist(
govee_lan>            ^^^^^^^^^^^^^^^^^^^
govee_lan>   File "/nix/store/krjrrcvwg0ap3dxx7iz4dc7n2j84fy1p-python3.11-setuptools-68.0.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 870, in _resolve_dist
govee_lan>     raise DistributionNotFound(req, requirers)
govee_lan> pkg_resources.DistributionNotFound: The 'govee-led-wez>=0.0.15' distribution was not found and is required by the application
```
We could probably catch that without the trace but I am waiting for feedback from someone how to continue this.

Edit2: Turns out we also need to somehow forward the propagatedBuildInputs. My quick and dirty fix is probably not good enough to be picked here https://github.com/SuperSandro2000/nixpkgs/commit/00c64393bc07c33eb3e30971cc5b669d02d289dc
