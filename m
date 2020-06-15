From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRecompileBytecodeHook regressions
Date: Mon, 15 Jun 2020 16:52:16 +0000
Message-ID: <90516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This hook was introduced for reproducibility in #90208.

Issues:
- some packages don't have a site-packages folder https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-644051108 (`gtk-doc`)
- package may install tests that are written for Python 2 (`python2.pkgs.linecache2`). We should not install tests (https://github.com/NixOS/nixpkgs/issues/12379). A hook is ran that removes tests 3973a3c79c255db358a82f1ffc88dc2cda0f03d6. Maybe order of execution is a problem here?

Work-around for now is to disable the recompilation of reproducible bytecode by setting
```
dontUsePythonRecompileBytecode = true;
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90516
