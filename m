From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixopsUnstable` fails to build due to `libvirt` error
Date: Thu, 02 Feb 2023 23:08:15 +0000
Message-ID: <214280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214280
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build -f'<nixpkgs>' nixopsUnstable`

### Build log
[/nix/store/9g78i9dr3p4gmw7fjifbgmm9nl4snjvg-python3.10-libvirt-python-8.10.0.drv](https://gist.github.com/nightkr/edc33acbc68e4731ef4493e8de2937c3)

In particular, the wheel build for libvirt-python fails with the following error:
```
Building wheels for collected packages: libvirt-python
  Running command python setup.py bdist_wheel
  running bdist_wheel
  running build
  running build_py
  Missing type converters:
  int *:1
  ERROR: failed virDomainFDAssociate
  Traceback (most recent call last):
    File "<string>", line 2, in <module>
    File "<pip-setuptools-caller>", line 34, in <module>
    File "/build/libvirt-python-8.10.0/setup.py", line 337, in <module>
      setup(name = 'libvirt-python',
    File "/nix/store/yvv04lrgq2m4vkwlzs9jv720vj9jhdzy-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/__init__.py", line 87, in setup
...skipping...
      super().run_command(command)
    File "/nix/store/yvv04lrgq2m4vkwlzs9jv720vj9jhdzy-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
      cmd_obj.run()
    File "/build/libvirt-python-8.10.0/setup.py", line 155, in run
      subprocess.check_call([sys.executable, "generator.py", "libvirt", apis[0], "py"])
    File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/subprocess.py", line 369, in check_call
      raise CalledProcessError(retcode, cmd)
  subprocess.CalledProcessError: Command '['/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/bin/python3.10', 'generator.py', 'libvirt', '/nix/store/4bn5xygrcqnnjcgw7x3bi2dfrzs3ic8c-libvirt-9.0.0/share/l>
  error: subprocess-exited-with-error
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@adisbladis @aminechikhaoui

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
bash: warning: setlocale: LC_ALL: cannot change locale (en_DK.UTF-8)
/nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_DK.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(n): `"nixpkgs, nixpkgs-21.11-21.11"`
 - nixpkgs: `/home/teo/.nix-defexpr/channels/nixpkgs`
```
I'm running on the latest nixpkgs-unstable, which is `23.05pre450316.79feedf3853`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214280
