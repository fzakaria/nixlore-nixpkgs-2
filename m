From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pympress|python-gi missing GLIBC
Date: Tue, 09 Mar 2021 17:10:56 +0000
Message-ID: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After installing `pympress` though `nix-env` and attempting to execute `pympress slides.pdf`, the following stack trace is returned:
```
Traceback (most recent call last):
  File "/nix/store/b9624h1jpr90k40cv3mw9b89i35jnaj2-pympress-1.5.1/bin/..pympress-wrapped-wrapped", line 6, in <module>
    from pympress.__main__ import main
  File "/nix/store/b9624h1jpr90k40cv3mw9b89i35jnaj2-pympress-1.5.1/lib/python3.8/site-packages/pympress/__main__.py", line 66, in <module>
    import gi
  File "/nix/store/463l6zzw36is0jdpasyb5m570c2iyg3z-python-environment/lib/python3.8/site-packages/gi/__init__.py", line 40, in <module>
    from . import _gi
ImportError: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libglib-2.0.so.0)
```
This likely indicates a missing dependency or package build issue?

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i pympress`
2. `pympress`

**Expected behavior**
No stack trace, trying out the application for a presentation, not sure what to expect otherwise.

**Additional context**

Using latest nixpkgs unstable, NixOS/nixpkgs@a2b0ea6865b2346ceb015259c76e111dcca039c5.

Uninstalling and then building and installing shows a different error that appears more of an upstream issue(?):
```bash
nix-env --uninstall pympress
nix build nixpkgs.pympress
nix-env -iA nixpkgs.pympress
pympress
```
```
<... lots of GTK warnings ... >
ged' is invalid for instance '0xde85f0' of type 'GInotifyFileMonitor'
  self.add_from_file(util.get_ui_resource_file(resource_name))
Traceback (most recent call last):
  File "/nix/store/4j5j6m9i8g1j02ijxmdn69lmw7r3gvwi-pympress-1.5.1/bin/..pympress-wrapped-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/4j5j6m9i8g1j02ijxmdn69lmw7r3gvwi-pympress-1.5.1/lib/python3.8/site-packages/pympress/__main__.py", line 167, in main
    gui = ui.UI()
  File "/nix/store/4j5j6m9i8g1j02ijxmdn69lmw7r3gvwi-pympress-1.5.1/lib/python3.8/site-packages/pympress/ui.py", line 209, in __init__
    self.make_cwin()
  File "/nix/store/4j5j6m9i8g1j02ijxmdn69lmw7r3gvwi-pympress-1.5.1/lib/python3.8/site-packages/pympress/ui.py", line 252, in make_cwin
    self.c_frame.set_property("yalign", self.config.getfloat('content', 'yalign'))
TypeError: object of type `GtkAspectFrame' does not have property `yalign'
```
**Notify maintainers**

CC: @tbenst

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3341.df8e3bd1109 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3398.f26c6ddc472"`
 - channels(kb): `"nixpkgs-21.05pre273941.a2b0ea6865b"`
 - nixpkgs: `/home/kb/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115576
