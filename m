From: "qaristote" <qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonPackages.docutils` build fails with `Package 'docutils' requires a different Python: 2.7.18 not in '>=3.7'`
Date: Tue, 30 Aug 2022 18:33:24 +0000
Message-ID: <189003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189003
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pythonPackages.docutils`

### Build log
```
error: builder for '/nix/store/jad32c2vzvhmk5lb4vg3w89aqywf97zd-python2.7-docutils-0.19.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'docutils-0.19.dist-info/top_level.txt'
       > adding 'docutils-0.19.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/docutils-0.19/dist /build/docutils-0.19
       > DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.
       > Processing ./docutils-0.19-py2-none-any.whl
       > ERROR: Package 'docutils' requires a different Python: 2.7.18 not in '>=3.7'
```

### Additional context

I'm using `nixpkgs-unstable`.

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.4, NixOS, 22.11 (Raccoon), 22.11pre404282.324c8aaf25b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(user): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189003
