From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.pydeck does not build: ValueError: invalid pyproject.toml config: `project`
Date: Tue, 10 May 2022 23:13:11 +0000
Message-ID: <172411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172411
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
python39Packages.pydeck does not build: ValueError: invalid pyproject.toml config: `project` due to updated setuptools in nixpkgs. There is a fix upstream https://github.com/visgl/deck.gl/pull/6777.

### Steps To Reproduce
```
nix-shell -p '(python39Packages.pydeck.overrideAttrs (attrs: {
  doCheck = false;
  doInstallCheck = false;
}))'
```
...
```
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
/nix/store/xi8ha1k3mjpmnmmi5fp7fmq41f2wwghm-python3.9-setuptools-61.2.0/lib/python3.9/site-packages/setuptools/config/pyprojecttoml.py:103: _ExperimentalProjec
tMetadata: Support for project metadata in `pyproject.toml` is still experimental and may be removed (or change) in future releases.
  warnings.warn(msg, _ExperimentalProjectMetadata)
configuration error: `project` must not contain {'requires'} properties
```
### Expected behavior
pydeck builds

### Notify maintainers
@Creator54 @jonringer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.62.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.9 (Maipo), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(alex): `"nixpkgs"`
 - nixpkgs: `/u/alex/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172411
