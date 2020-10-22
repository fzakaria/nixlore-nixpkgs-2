From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling pyobjc on python3Packages
Date: Thu, 22 Oct 2020 12:02:09 +0000
Message-ID: <101360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101360
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`pyobjc` fails to build when the `disabled = isPy3k;` line is removed and one attempts to build the package for Python 3. Currently, barely any packages in nixpkgs depend on `pyobjc` but making something like `swaglyrics` (which is a Python 3 application) buildable on macOS requires `pyobjc` as a dependency. It would be nice to investigate why the build fails and what can be done.

**Snipped build log**
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python3.8-pyobjc-6.2.2.drv-0/pyobjc-6.2.2/dist /private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-python3.8-pyobjc-6.2.2.drv-0/pyobjc-6.2.2
Processing ./pyobjc-6.2.2-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement pyobjc-framework-LinkPresentation==6.2.2; platform_release >= "19.0" (from pyobjc==6.2.2) (from versions: none)
ERROR: No matching distribution found for pyobjc-framework-LinkPresentation==6.2.2; platform_release >= "19.0" (from pyobjc==6.2.2)
```

**To Reproduce**
`nix-build -A python3Packages.pyobjc`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101360
