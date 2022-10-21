From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numba is broken with cudaSupport = true
Date: Fri, 21 Oct 2022 09:29:30 +0000
Message-ID: <197045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197045
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Just looks like the cuda patch fails:

On nixos-unstable.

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/s69sx2va20j7casl68dsf0b2xjjv0ic2-numba-0.56.2.tar.gz
source root is numba-0.56.2
setting SOURCE_DATE_EPOCH to timestamp 1662090503 of file numba-0.56.2/numba/_version.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/0iwnffpny3a6i49m1hxwqv59z50dm6q2-cuda_path.patch
patching file numba/cuda/cuda_paths.py
Hunk #2 FAILED at 32.
Hunk #3 succeeded at 61 with fuzz 2 (offset -10 lines).
Hunk #4 succeeded at 77 (offset -10 lines).
1 out of 4 hunks FAILED -- saving rejects to file numba/cuda/cuda_paths.py.rej
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197045
