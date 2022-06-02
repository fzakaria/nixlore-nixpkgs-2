From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DVC 2.10.2 unpinned dependencies causes issues with file imports
Date: Thu, 02 Jun 2022 03:22:27 +0000
Message-ID: <175885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175885
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The dvc package unpins scmrepo and grandalf; which will cause issues according to their developers. For dvc 2.10.2 ; scmrepo /has/ to be at  0.0.19 due to pathing changes

The particular issue I am experiencing is that dvc fails to import files from git repos in the current 22.05 / unstable nixpkgs

### Steps To Reproduce
Steps to reproduce the behavior:
1. `mkdir dvcbug && cd dvcbug && git init`
2. `nix run nixpkgs#dvc -- init`
3. `nix run nixpkgs#dvc -- import git@github.com:iterative/example-get-started data/data.xml`
4. See error 
```console
Importing 'data/data.xml (git@github.com:iterative/example-get-started)' -> 'data.xml'
ERROR: failed to import 'data/data.xml' from 'git@github.com:iterative/example-get-started'. - The path 'data/data.xml' does not exist in the target repository 'git@github.com:iterative/example-get-started' neither as a DVC output nor as a Git-tracked file.: [Errno 2] No such file or directory: '/tmp/tmpyzehuj22dvc-clone/data/data.xml'
```

### Expected behavior
File to be imported correctly

### Screenshots


### Additional context
This used to work around `3ed7f12b5f926430015c4fb185b3288f6689c4c8`

### Notify maintainers
@CMCDragonkai @fab

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[machineer@nixos:~/Programming/dvcbug]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev
copying path '/nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.11, NixOS, 22.05 (Quokka), 22.05.342.a634c8f6c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(machineer): `"TheAncientGoat"`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175885
