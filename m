From: "akiross" <akiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DVC 2.9.3 has a bug in the dvc daemon patch
Date: Thu, 03 Feb 2022 15:28:31 +0000
Message-ID: <157998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157998
X-GitHub-Login: akiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There's a bug in the dvc daemon patch updated in PR #155094, here the relevant lines
```
+    cmd = [ "@dvc@" , "daemon", "-q"] + args
+    env = None
     env[DVC_DAEMON] = "1"
```
this causes env to be `None`d and being indexed the line after that, which raises an error when running `dvc init` or other commands
```
Traceback (most recent call last):
  File "/nix/store/c4m423nh1nqqrx793qrlxxm1m8vzwkli-dvc-2.9.3/bin/.dvc-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/c4m423nh1nqqrx793qrlxxm1m8vzwkli-dvc-2.9.3/lib/python3.9/site-packages/dvc/main.py", line 98, in main
    analytics.collect_and_send_report(args, ret)
  File "/nix/store/c4m423nh1nqqrx793qrlxxm1m8vzwkli-dvc-2.9.3/lib/python3.9/site-packages/dvc/analytics.py", line 37, in collect_and_send_report
    daemon(["analytics", fobj.name])
  File "/nix/store/c4m423nh1nqqrx793qrlxxm1m8vzwkli-dvc-2.9.3/lib/python3.9/site-packages/dvc/daemon.py", line 108, in daemon
    env[DVC_DAEMON] = "1"
TypeError: 'NoneType' object does not support item assignment
```
### Steps To Reproduce
1. Get a dev shell with dvc 2.9.3, I used `nix shell nixpkgs/nixos-unstable#dvc`
2. `git init` a repository, then `dvc init` it as well

### Expected behavior
DVC initializes the repository without errors.

### Notify maintainers
@fabaff @CMCDragonkai

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12-100.fc34.x86_64, Fedora, 34 (Server Edition)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157998
