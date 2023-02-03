From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pyathena: Add fsspec to propagatedBuildInputs
Date: Fri, 03 Feb 2023 09:37:17 +0000
Message-ID: <214338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214338
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add fsspec to `python3Packages.pyathena` propagatedBuildInputs.


Before the change `pyathena` failed with

```
$ nix build --no-link github:NixOS/nixpkgs#python3.pkgs.pyathena
error: builder for '/nix/store/vrr5fb76cg5si8a41chfc3ghnfcq0rb3-python3.10-pyathena-2.19.0.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/pyathena-2.19.0/dist /build/pyathena-2.19.0
       > Processing ./pyathena-2.19.0-py3-none-any.whl
       > Requirement already satisfied: boto3>=1.26.4 in /nix/store/xb7y4jgmb89fn9vzcdyqsgavc16yiw7i-python3.10-boto3-1.26.38/lib/python3.10/site-packages (from pyathena==2.19.0) (1.26.38)
       > ERROR: Could not find a version that satisfies the requirement fsspec (from pyathena) (from versions: none)
       > ERROR: No matching distribution found for fsspec
       >
       For full logs, run 'nix log /nix/store/vrr5fb76cg5si8a41chfc3ghnfcq0rb3-python3.10-pyathena-2.19.0.drv'.
```

@turion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214338
base-commit: 7c0fd8318e029d45b7ef2d0602cced43864f7dc2
