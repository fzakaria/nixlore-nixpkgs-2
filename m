From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextflow 22.10.6 : cannot connect to internet
Date: Sat, 01 Apr 2023 16:36:37 +0000
Message-ID: <224242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224242
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest update introduced a sandbox environment in nix package. It should be the way of doing things as the nextflow binary (actually a script with binary in it...) tries to download some dependencies apparently.

But execution fails on my test. A fix is to disable the sandbox as previous versions. Thanks !

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install 22.10.6 from unstable
2. ./result/bin/nextflow gives
```

ERROR: Cannot download nextflow required file -- make sure you can connect to the internet

Alternatively you can try to download this file:
    https://www.nextflow.io/releases/v22.10.6/nextflow-22.10.6-all.jar

and save it as:
    .//nix/store/md2b1ah4d7ivj82k8xxap30dmdci00pa-nextflow-22.10.6/bin/.nextflow-wrapped
```
### Expected behavior
Outputs help message.

### Additional context
This did not occurred with 22.10.4

### Notify maintainers
@wegank

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info
copying path '/nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-348.el8.0.2.x86_64, Rocky Linux, 8.5 (Green Obsidian), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(1565): `"nixpkgs"`
 - channels(1629): `"nixpkgs-22.05"`
 - channels(1696): `"nixpkgs"`
 - channels(1038): `"nixpkgs"`
 - nixpkgs: `/Home/Users/apraga/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224242
