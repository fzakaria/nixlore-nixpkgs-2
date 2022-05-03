From: "viq" <viq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: salt requires a patch to work with new Jinja2
Date: Tue, 03 May 2022 13:57:37 +0000
Message-ID: <171400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171400
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`salt` (both master and minion) fail to run with
```
May 03 04:42:03 tonei salt-master[2721296]:   File "/nix/store/ccrxb3n4rzdxblraz8anhy3j8bi0dk90-salt-3004.1/lib/python3.9/site-packages/salt/utils/jinja.py", line 28, in <module>
May 03 04:42:03 tonei salt-master[2721296]:     from jinja2 import BaseLoader, Markup, TemplateNotFound, nodes
May 03 04:42:03 tonei salt-master[2721296]: ImportError: cannot import name 'Markup' from 'jinja2' (/nix/store/4yicnl0ycpjqb5z3np5c53y619p5zv3s-python3.9-Jinja2-3.1.1/lib/python3.9/site-packages/jinja2/__init__.py)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.salt.master.enable=true;`
2. `nixos-rebuild switch`

### Expected behavior
Services working

### Additional context
https://github.com/saltstack/salt/pull/61856 is supposed to fix the issue.

### Notify maintainers

@Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre373314.6766fb6503a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(viq): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171400
