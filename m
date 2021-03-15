From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OctoPrint: Restoring from backup not working
Date: Mon, 15 Mar 2021 21:33:15 +0000
Message-ID: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
when uploading an old backup to restore it, the permissions prevent from restoring the backup
```
Uploading backup, this can take a while. Please wait...
Found config folder backup from prior restore, deleting it...
Restoring from backup... 
Unpacking backup to /tmp/tmpz4y797i0...
UnpackedRenaming /var/lib/octoprint to /var/lib/octoprint.bck...
Removing temporary unpacked folder
Error while running restoreTraceback (most recent call last):  File "/nix/store/00gw6mj6585zmki0a0mnx08yvldq5kmg-python3-3.8.8/lib/python3.8/shutil.py", line 791, in move
    os.rename(src, real_dst)PermissionError: [Errno 13] Permission denied: '/var/lib/octoprint' -> '/var/lib/octoprint.bck/octoprint'
During handling of the above exception, another exception occurred:Traceback (most recent call last):  File "/nix/store/rrvbjrqcbm9yxsy72wmfkf4f9i31pvlb-python3.8-OctoPrint-1.4.2/lib/python3.8/site-packages/octoprint/plugins/backup/__init__.py", line 907, in _restore_backup
    shutil.move(basedir, basedir_backup)  File "/nix/store/00gw6mj6585zmki0a0mnx08yvldq5kmg-python3-3.8.8/lib/python3.8/shutil.py", line 803, in move
    rmtree(src)  File "/nix/store/00gw6mj6585zmki0a0mnx08yvldq5kmg-python3-3.8.8/lib/python3.8/shutil.py", line 722, in rmtree
    onerror(os.rmdir, path, sys.exc_info())  File "/nix/store/00gw6mj6585zmki0a0mnx08yvldq5kmg-python3-3.8.8/lib/python3.8/shutil.py", line 720, in rmtree
    os.rmdir(path)
PermissionError: [Errno 13] Permission denied: '/var/lib/octoprint' 
Restore failed! Check the above output and octoprint.log for reasons as to why.
Removing temporary zip
```
**To Reproduce**
Steps to reproduce the behavior:
1. upload backup-file via webinterface
2. wait for error

**Expected behavior**
No Error and everything is restored.

**Additional context**
i know how to restore this by hand, so this is not a major problem for me.

**Notify maintainers**

@abbradar @gebner @WhittlesJr

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09.git.2821518e360M (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3456.bba2f2bdc4d, nixos-unstable-21.05pre275232.29b0d4d0b60"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: octoprint
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116473
