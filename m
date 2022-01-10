From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashfocus not building: pyyaml<6.0,>=5.1
Date: Mon, 10 Jan 2022 21:32:00 +0000
Message-ID: <154342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154342
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
flashfocus won't build because pyyaml has a too recent version.
probably since pyyaml 6.0:
https://github.com/NixOS/nixpkgs/commit/db01e386f4fe725bfd1f733c26e74dc838156233#diff-97e5ee71df84aa882e708ef9f2ef0a816debc352c0569cdfdf759111004e2910

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p flashfocus

### Expected behavior
To build without errors
``` shell
ERROR: Could not find a version that satisfies the requirement pyyaml<6.0,>=5.1 (from flashfocus) (from versions: none)
ERROR: No matching distribution found for pyyaml<6.0,>=5.1
error: builder for '/nix/store/xxxxxxxxxxxxxx-flashfocus-2.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'flashfocus-2.2.3.dist-info/top_level.txt'
       > adding 'flashfocus-2.2.3.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/flashfocus-2.2.3/dist /build/flashfocus-2.2.3
       > Processing ./flashfocus-2.2.3-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement pyyaml<6.0,>=5.1 (from flashfocus) (from versions: none)
       > ERROR: No matching distribution found for pyyaml<6.0,>=5.1
       For full logs, run 'nix log /nix/store/xxxxxxxxxxx-flashfocus-2.2.3.drv'.
```
### Notify maintainers
@Artturin (flashfocus)
@dotlambda (pyyaml)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154342
