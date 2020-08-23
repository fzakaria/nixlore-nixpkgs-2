From: "rudolph9" <rudolph9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multibootusb: `/bin/sh: parted: command not found`
Date: Sun, 23 Aug 2020 01:51:31 +0000
Message-ID: <96048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96048
X-GitHub-Login: rudolph9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`multibootusb` pkg expects the `parted` to be available in the path. 

**To Reproduce**
Steps to reproduce the behavior:
1. Using NixOS 20.03 stable (system-wide)
2. Run `nix-shell -p multibootusb`
3. Run `sudo multibootusb` and you should see the following:
```
Extracting syslinux 64 bit...
Extracting syslinux modules to multibootusb directory...
Using pyudev for detecting USB drives...
	/dev/sdc
	/dev/sdc1
Selected device /dev/sdc
/bin/sh: parted: command not found
Traceback (most recent call last):
  File "/nix/store/gg68mc7bjm2g4g6sp9037h5wv90lvgnl-multibootusb-9.2.0/lib/python3.6/site-packages/scripts/mbusb_gui.py", line 162, in onComboChange
    usb.gpt_device(config.usb_disk)
  File "/nix/store/gg68mc7bjm2g4g6sp9037h5wv90lvgnl-multibootusb-9.2.0/lib/python3.6/site-packages/scripts/usb.py", line 403, in gpt_device
    _cmd_out = subprocess.check_output("parted  " + dev_name + " print", shell=True)
  File "/nix/store/b44iazh7w9iflqlyl1l2hrgmr5hd2znq-python3-3.6.10/lib/python3.6/subprocess.py", line 356, in check_output
    **kwargs).stdout
  File "/nix/store/b44iazh7w9iflqlyl1l2hrgmr5hd2znq-python3-3.6.10/lib/python3.6/subprocess.py", line 438, in run
    output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command 'parted  /dev/sdc print' returned non-zero exit status 127.
Aborted
```

**Expected behavior**
It to work correctly without having to manually add any additional packages

**Screenshots**
N/A

**Additional context**
You can work around the issue by manually installing the `parted` pkg
```
$ nix-shell -p multibootusb -p parted
```

**Notify maintainers**
@jD91mZM2 @bjornfor


**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 19.09.2145.c2c5dcc00b0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  multibootusb
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96048
