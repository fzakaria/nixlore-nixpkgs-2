From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backintime errors out on launch (Module 'packaging' not found)
Date: Thu, 06 Jul 2023 19:35:05 +0000
Message-ID: <241966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241966
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Backintime gives the following error when launched
```
 backintime
Traceback (most recent call last):
  File "/nix/store/nsp76fn0fp8lh0jkkn8c0y4bz3zzrljw-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/backintime.py", line 28, in <module>
    import config
  File "/nix/store/nsp76fn0fp8lh0jkkn8c0y4bz3zzrljw-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/config.py", line 45, in <module>
    import tools
  File "/nix/store/nsp76fn0fp8lh0jkkn8c0y4bz3zzrljw-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/tools.py", line 37, in <module>
    from packaging.version import Version
ModuleNotFoundError: No module named 'packaging'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#backintime` (or `nix-shell -p backintime`)
2. run `backintime-qt`
3. application does not launch, giving the above error

### Expected behavior
The application to launch, without errors.

### Notify maintainers

Maintainers list is empty, last change was from the @r-ryantm bot

### Metadata
```console
shaun@natrix ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230610.d3bb401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/0yzh1r9mhsr4vp5w96y3i0jgz3m2qzv6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241966
