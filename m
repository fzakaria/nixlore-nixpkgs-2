From: "kwaerner" <kwaerner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba-tool crashes (missing dependencies)
Date: Sun, 01 Aug 2021 21:33:13 +0000
Message-ID: <132355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132355
X-GitHub-Login: kwaerner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`samba-tool` is an integral tool for creating, managing and backing up Samba domain controllers. It is only built in the samba4Full package when DC support is enabled. Simply running `samba-tool` is enough to trigger a crash since the Python dependency `tdb` is not present.

### Steps To Reproduce
1. `nix-shell -p samba4Full --command samba-tool`

### Expected behavior
`samba-tool` displays a help message.

### Screenshots
```console
ERROR(<class 'ModuleNotFoundError'>): uncaught exception - No module named 'tdb'
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/bin/samba-tool", line 44, in <module>
    retval = cmd._run("samba-tool", subcommand, *args)
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/lib/python3.8/site-packages/samba/netcmd/__init__.py", line 259, in _run
    cmd = self.subcommands[cmd_name]
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/lib/python3.8/site-packages/samba/netcmd/main.py", line 35, in __getitem__
    self[attr] = getattr(__import__('samba.netcmd.%s' % package,
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/lib/python3.8/site-packages/samba/netcmd/delegation.py", line 23, in <module>
    from samba import provision
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/lib/python3.8/site-packages/samba/provision/__init__.py", line 50, in <module>
    from samba.samba3 import smbd, passdb
  File "/nix/store/5ksfz6ba9c3g03sczapdcr3c2ak3acbh-samba-4.14.4/lib/python3.8/site-packages/samba/samba3/__init__.py", line 27, in <module>
    import tdb
```
### Additional context
* A workaround exists [here - #105486 (comment)](https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-748497131).
* A pull request that fixes this was submitted [here - #105486](https://github.com/NixOS/nixpkgs/pull/108177), but was withdrawn without any additional information.

### Notify maintainers
@aneeshusa

### Metadata
```console
[user@host:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.05.1669.973910f5c31 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.05.1669.973910f5c31"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132355
