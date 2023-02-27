From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2 -- cryptography (required: ('>=3.3.2', '<38.0.5')) (version installed: 39.0.1)
Date: Mon, 27 Feb 2023 17:24:41 +0000
Message-ID: <218648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218648
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. sudo nix-channel --list # nixos https://nixos.org/channels/nixos-unstable
2. nix-shell -p awscli2
### Build log
```console
$ nix-shell -p awscli2
this derivation will be built:
  /nix/store/mwhg68xjr9z2h76wl5dzh45bhv0k3lbz-awscli2-2.10.1.drv
building '/nix/store/mwhg68xjr9z2h76wl5dzh45bhv0k3lbz-awscli2-2.10.1.drv'...
[..]
unpacking source archive /nix/store/kmn4b6bdvb82kabsp7jicdhydysxjnqm-source
[..]
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
[..]
configure flags: --prefix=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1 --bindir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/bin --sbindir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/sbin --includedir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/include --oldincludedir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/include --mandir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/share/man --infodir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/share/info --docdir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/share/doc/awscli --libdir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/lib --libexecdir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/libexec --localedir=/nix/store/6r9z26qf3zkm93nsc6r36p9xyilnvr34-awscli2-2.10.1/share/locale
checking for a Python interpreter with version >= 3.8... python
checking for python... /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/bin/python
checking for python version... 3.10
checking for python platform... linux
checking for GNU default python prefix... ${prefix}
checking for GNU default python exec_prefix... ${exec_prefix}
checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.10/site-packages
checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.10/site-packages
checking for sqlite3... yes
checking for --with-install-type... system-sandbox
checking for --with-download-deps... Traceback (most recent call last):
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/runpy.py", line 196, in _run_module_as_main
[...]
utils.UnmetDependenciesException: Environment requires following Python dependencies:

cryptography (required: ('>=3.3.2', '<38.0.5')) (version installed: 39.0.1)

[...]
configure: error: "Python dependencies not met."
error: builder for '/nix/store/mwhg68xjr9z2h76wl5dzh45bhv0k3lbz-awscli2-2.10.1.drv' failed with exit code 1;

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@bhipple
@davegallant
@bryanasdev000
@devusb

last commit @r-ryantm with @anthonyroussel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10-zen1, NixOS, 23.05 (Stoat), 23.05pre458394.7f5639fa3b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(pl): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218648
