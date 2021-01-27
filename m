From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt default network is broken
Date: Wed, 27 Jan 2021 17:35:45 +0000
Message-ID: <110142.c768451695@nixpkgs.nixlore.dev>
In-Reply-To: <110142@nixpkgs.nixlore.dev>
References: <110142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110142#issuecomment-768451695
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's related... When I try to start a VM using Gnome-boxes or Virtual-manager with VM using bridge this error happens:

```
Erro ao iniciar o dominio: internal error: /run/wrappers/bin/qemu-bridge-helper --br=virbr0 --fd=33: failed to communicate with bridge helper: Transport endpoint is not connected
stderr=failed to parse default acl file `/nix/store/2h7s274cwhw708giflvr1p3329ypm3vr-qemu-5.2.0/libexec/../etc/qemu/bridge.conf'


Traceback (most recent call last):
  File "/nix/store/dhn1d3f5pwgqzzkjzl6miyfz09hcr5pb-virt-manager-3.1.0/share/virt-manager/virtManager/asyncjob.py", line 65, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/dhn1d3f5pwgqzzkjzl6miyfz09hcr5pb-virt-manager-3.1.0/share/virt-manager/virtManager/asyncjob.py", line 101, in tmpcb
    callback(*args, **kwargs)
  File "/nix/store/dhn1d3f5pwgqzzkjzl6miyfz09hcr5pb-virt-manager-3.1.0/share/virt-manager/virtManager/object/libvirtobject.py", line 57, in newfn
    ret = fn(self, *args, **kwargs)
  File "/nix/store/dhn1d3f5pwgqzzkjzl6miyfz09hcr5pb-virt-manager-3.1.0/share/virt-manager/virtManager/object/domain.py", line 1330, in startup
    self._backend.create()
  File "/nix/store/c2k97p6l7w3ga58slpzlc84ca9djl2df-python3.8-libvirt-6.8.0/lib/python3.8/site-packages/libvirt.py", line 1334, in create
    raise libvirtError('virDomainCreate() failed')
libvirt.libvirtError: internal error: /run/wrappers/bin/qemu-bridge-helper --br=virbr0 --fd=33: failed to communicate with bridge helper: Transport endpoint is not connected
stderr=failed to parse default acl file `/nix/store/2h7s274cwhw708giflvr1p3329ypm3vr-qemu-5.2.0/libexec/../etc/qemu/bridge.conf'
```
