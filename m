From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkg-config` missing packages in search path
Date: Fri, 25 Nov 2022 08:24:05 +0000
Message-ID: <202802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202802
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkg-config` appears not to be able to properly locate `.pc` files.

I'm trying to install pypa package `libvirt-python`. 
This specific package needs access to `libvirt` development headers, but `pkg-config` is unfortunately not able to locate libvirt  `.pc` files in Nix user-environment folders.

```
bash-5.1# pip install --user libvirt-python
Collecting libvirt-python
  Using cached libvirt-python-8.9.0.tar.gz (240 kB)
  Preparing metadata (setup.py) ... done
Using legacy 'setup.py install' for libvirt-python, since package 'wheel' is not installed.
Installing collected packages: libvirt-python
  Running setup.py install for libvirt-python ... error
  error: subprocess-exited-with-error
  
  × Running setup.py install for libvirt-python did not run successfully.
  │ exit code: 1
  ╰─> [59 lines of output]
      Package libvirt was not found in the pkg-config search path.
      Perhaps you should add the directory containing `libvirt.pc'
      to the PKG_CONFIG_PATH environment variable
      No package 'libvirt' found
      Package libvirt was not found in the pkg-config search path.
      Perhaps you should add the directory containing `libvirt.pc'
      to the PKG_CONFIG_PATH environment variable
      No package 'libvirt' found
      running install
```

I found workaround by adding explicitly the proper user-environment folder in `PKG_CONFIG_PATH` :

```
bash-5.1# find /nix/store/ -name 'libvirt.pc'            
/nix/store/zrv1kd4zg6mcjakxf96k9nasy6fwjkbl-user-environment/lib/pkgconfig/libvirt.pc
/nix/store/dbikqw0wf3cgikqzrk0brvfy5r2xgfbq-libvirt-8.1.0/lib/pkgconfig/libvirt.pc
/nix/store/xbygzbcxklbgjdllql630kgi7l5rdqvi-user-environment/lib/pkgconfig/libvirt.pc

bash-5.1# export PKG_CONFIG_PATH=/nix/store/zrv1kd4zg6mcjakxf96k9nasy6fwjkbl-user-environment/lib/pkgconfig
bash-5.1# pip install --user libvirt-python
...
Successfully installed libvirt-python-8.9.0
```

Is there any way for the wrapper to discover these files on its own ?

### Steps To Reproduce

I'm doing this test bench in a Nix docker image.

Steps to reproduce the behavior:
1. run `nixos/nix:2.11.1` docker image
2. `nix-env -iA nixpkgs.python310 nixpkgs.python310Packages.pip nixpkgs.gcc nixpkgs.libvirt nixpkgs.pkg-config`
3. `pip install --user setuptools libvirt-python`

### Expected behavior

`pkg-config` should discover any relevant `.pc` file in Nix Store user-environments (?)

### Notify maintainers

@Ericson2314 @FRidh @Artturin @prusnak @alyssais @siraben 

Thanks alot :pray:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202802
