From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU guest agent fails to start
Date: Wed, 14 Dec 2022 07:50:50 +0000
Message-ID: <206034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206034
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm running a NixOS QEMU VM in which I enable the guest agent and `spice-vdagent` to get, among other things, copy and paste between host and guest
```
  virtualisation = {
    cores = 4;
    diskImage = "/home/.../vm-disk.qcow2";
    diskSize  = 1024;
    hypervGuest.enable = true;
    memorySize = 8192;
    qemu.guestAgent.enable = true;
    qemu.options = [ "-display sdl,gl=on" "-vga virtio" ];
  };

  # Enable clipboard sharing with host
  services.spice-vdagentd.enable = true;
```
Copy and paste doesn't work and if I check the status of the guest agent I see that it fails
![image](https://user-images.githubusercontent.com/7670450/207531619-7248f6dc-00e2-4533-ba28-c57a3c8409b2.png)

In particular the directory `/run/qemu-ga` doesn't exist in the guest disk image. I suppose that's the reason for the failure.

The `spice-vdagentd.service` does run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a NixOS QEMU VM with `virtualisation.qemu.guestAgent.enable = true;` and `services.spice-vdagentd.enable = true;` in the `configuration.nix` file.
2. Start the VM and check the status of the guest agent service `systemctl status qemu-guest-agent.service`.
3. Check copy/paste between host and guest.

### Expected behavior
With the guest agent and `spice-vdagent` service I would expect copy and paste to work between host and guest.

### Notify maintainers
@teto @pennae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 22.11 (Raccoon), 22.11.726.04a75b2eecc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206034
