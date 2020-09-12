From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KVM/qemu/libvirt: image ownership problems? "Could not reopen file: permission denied"
Date: Sat, 12 Sep 2020 13:43:41 +0000
Message-ID: <97844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97844
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to create a virtual machine using virt-manager, I run into the following error:
```
Unable to complete install: 'internal error: process exited while connecting to monitor: 2020-09-12T13:38:19.996252Z qemu-system-x86_64: -drive file=/somepath/nixos.qcow2,format=qcow2,if=none,id=drive-ide0-0-0: Could not reopen file: Permission denied'

Traceback (most recent call last):
  File "/nix/store/m67zrpwmyajrxf0c5c41zd595nynlym1-virt-manager-2.2.1/share/virt-manager/virtManager/asyncjob.py", line 75, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/m67zrpwmyajrxf0c5c41zd595nynlym1-virt-manager-2.2.1/share/virt-manager/virtManager/createvm.py", line 2089, in _do_async_install
    guest.installer_instance.start_install(guest, meter=meter)
  File "/nix/store/m67zrpwmyajrxf0c5c41zd595nynlym1-virt-manager-2.2.1/share/virt-manager/virtinst/install/installer.py", line 544, in start_install
    doboot, transient)
  File "/nix/store/m67zrpwmyajrxf0c5c41zd595nynlym1-virt-manager-2.2.1/share/virt-manager/virtinst/install/installer.py", line 491, in _create_guest
    domain = self.conn.createXML(install_xml or final_xml, 0)
  File "/nix/store/mjpn4cw8w8xqq9mc1jwk7yahwdzxxkam-python3.7-libvirt-5.4.0/lib/python3.7/site-packages/libvirt.py", line 3729, in createXML
    if ret is None:raise libvirtError('virDomainCreateXML() failed', conn=self)
libvirt.libvirtError: internal error: process exited while connecting to monitor: 2020-09-12T13:38:19.996252Z qemu-system-x86_64: -drive file=/somepath/nixos.qcow2,format=qcow2,if=none,id=drive-ide0-0-0: Could not reopen file: Permission denied
```

The permissions for the image get changed to: `-r--r--r--  1 root    root  nixos.qcow2`
How do I fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97844
