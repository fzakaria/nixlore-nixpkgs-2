From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Platformio fails to build on nixos-unstable
Date: Thu, 04 Nov 2021 06:22:08 +0000
Message-ID: <144580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144580
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Platformio fails to build in nixos-unstable channel due to missing click dependency.

### Steps To Reproduce
Install platformio from nix-unstable channel
(eg `nix shell github:nixos/nixpkgs/nixos-unstable#platformio`)

### Expected behavior
platformio builds and installs

### Screenshots
build log:
```@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./platformio-5.2.1-py3-none-any.whl
Requirement already satisfied: pyserial==3.* in /nix/store/dgp3mvkfnf6v0bz0qbh94cxqhi1hld4i-python3.9-pyserial-3.5/lib/python3.9/site-packages (from platformio==5.2.1) (3.5)
Requirement already satisfied: requests==2.* in /nix/store/wnd6rnxc2hqsam2r280xv4yy1bygd08n-python3.9-requests-2.26.0/lib/python3.9/site-packages (from platformio==5.2.1) (2.26.0)
Requirement already satisfied: marshmallow<4,>=2 in /nix/store/q88l2r8vixb8lwd3xjr1dks99c7jdhwh-python3.9-marshmallow-3.13.0/lib/python3.9/site-packages (from platformio==5.2.1) (3.13.0)
Requirement already satisfied: ajsonrpc==1.* in /nix/store/psjjfmi465alj58nyf9fxkv03j5infg9-python3.9-ajsonrpc-1.2.0/lib/python3.9/site-packages (from platformio==5.2.1) (1.2.0)
Requirement already satisfied: uvicorn==0.15.* in /nix/store/v23dcyqgpa635bki6bpj78047b3mswv7-python3.9-uvicorn-0.15.0/lib/python3.9/site-packages (from platformio==5.2.1) (0.15.0)
Requirement already satisfied: tabulate==0.8.* in /nix/store/b24qc1m69drij4vhi2pfi35hxsmyrzjm-python3.9-tabulate-0.8.9/lib/python3.9/site-packages (from platformio==5.2.1) (0.8.9)
ERROR: Could not find a version that satisfies the requirement click!=8.0.2,<9,>=7.1.2 (from platformio) (from versions: none)
ERROR: No matching distribution found for click!=8.0.2,<9,>=7.1.2
```
### Additional context
not broken in nixos-21.05

### Notify maintainers
@mogorman

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(dominic): `""`
 - channels(root): `"nixos-21.05pre287333.63586475587"`
 - nixpkgs: `/nix/store/k52v788y1q5jb6ksnbw0nk2b380j899i-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144580
