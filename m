From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jupyterlab_server` build fails with python3.9 due to missing deps
Date: Thu, 18 Aug 2022 14:04:32 +0000
Message-ID: <187289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187289
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build `python39Packages.jupyterlab_server`

### Build log
```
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
### Additional context
noticed here: https://github.com/NixOS/nixpkgs/pull/186703#issuecomment-1219501445

### Notify maintainers
@costrouc

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220813.8449a37`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.0pre20220812_af4e8b0`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs` (tracking latest master, 3e21d1c2499ee151e56de0cf6c0b482f77f652b1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187289
