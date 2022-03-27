From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: session-mode libvirt can't always find /run/libvirt/nix-helpers/qemu-bridge-helper
Date: Sun, 27 Mar 2022 00:18:51 +0000
Message-ID: <165897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165897
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I sometimes create a qemu VM in libvirt in "session mode", meaning that the libvirt daemon is running as my non-root user, and the system-wide libvirtd does not need to be running ([docs](https://libvirt.org/daemons.html#operating-modes)). This VM has a network bridge, which libvirt apparently creates by calling `/run/wrappers/bin/qemu-bridge-helper`, which in turn uses `/run/libvirt/nix-helpers/qemu-bridge-helper`. 

The problem is that `/run/libvirt` doesn't get fully populated until the system libvirtd gets started. Previously, in nixpkgs 7f9b6e2ba (from February), this wasn't noticeable because libvirtd.service was WantedBy libvirt-guests.service (which is WantedBy multi-user.target), so libvirtd would always be started on boot to populate that directory. Now, with 1d08ea2b, this is no longer the case, and libvirtd.service does not get started (presumably, if libvirt-guests.service actually needed to start a VM, then libvirtd.service would be socket-activated, but for me this is not the case). As a result, `/run/libvirt` doesn't get populated and my session-mode libvirt can't find `/run/libvirt/nix-helpers/qemu-bridge-helper`. 

### Steps To Reproduce
1. In python:
   ```python
   conn = libvirt.open('qemu:///session')
   dom = conn.createXML(Path('path/to/vm.xml').read_text())
   ```
   The VM's XML file defines a network bridge, which is why `qemu-bridge-helper` gets involved.
3. Get the following output:
   ```
   libvirt: QEMU Driver error : internal error: /run/wrappers/bin/qemu-bridge-helper --use-vnet --br=virbr0 --fd=29: failed to communicate with bridge helper: Transport endpoint is not connected
   stderr=/run/wrappers/bin/qemu-bridge-helper: cannot run `/run/libvirt/nix-helpers/qemu-bridge-helper': No such file or directory
   ...
   libvirt.libvirtError: internal error: /run/wrappers/bin/qemu-bridge-helper --use-vnet --br=virbr0 --fd=29: failed to communicate with bridge helper: Transport endpoint is not connected
   stderr=/run/wrappers/bin/qemu-bridge-helper: cannot run `/run/libvirt/nix-helpers/qemu-bridge-helper': No such file or directory
   ```

### Expected behavior
The libvirt user session should be usable without first starting the system-wide libvirtd.

### Additional context
If you start (and optionally stop) the system libvirtd.service before following the steps to reproduce, everything works fine, because the `/run/libvirt` directory gets populated. 

Probably, `/run/libvirt/nix-helpers/qemu-bridge-helper` should be put somewhere else, where session-mode daemons can use it without needing to have previously started system-mode libvirtd. (The same may be true of other stuff in `/run/libvirt` too.)

### Notify maintainers
libvirt maintainers: @lovesegfault, @fpletz, @globin 

### Metadata
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Okay, but I'm using flakes and that channel looks old. See relevant commit hashes above.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `"nixos-21.11pre333218.263ef4cc414, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165897
