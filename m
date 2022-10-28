From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: losing network after "big" nixos-rebuild switch
Date: Fri, 28 Oct 2022 11:58:13 +0000
Message-ID: <198267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198267
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `sudo nixos-rebuild switch` on a "big" nixpkgs upgrade (e.g. from ac20a8605b0f79be2d65d995cd347251cd5b984b to c132d0837dfb9035701dcd8fc91786c605c855c3) leaves my server without networking connectivity. When in this state, I can get the network back up with `sudo systemctl restart network-setup`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch` with "big" nixpkgs update (see above).
2. Network interface no longer has IP address.
3. `systemctl status dhcpcd` says `no valid interfaces found`. (Normally it's clear that it finds an interface and obtains an IP address.)

### Expected behavior
Doing `nixos-rebuild switch` shouldn't take down network interfaces and leaving them without IP address and require manually running `sudo systemctl restart network-setup` to fix it.

### Additional context
I'm using an ethernet bridge on my server, if that matters:
```nix
  # Add a bridge interface to be able to put libvirt/QEMU/KVM VMs directly on
  # the LAN.
  networking.bridges = {
    br0 = { interfaces = [ lan0 ]; };
  };
  # TODO: shouldn't have to turn off useDHCP just because dhcpcd doesn't enable
  # dhcp for bridges by default (that should be handled by the next line).
  # Ref. https://github.com/NixOS/nixpkgs/pull/82295
  networking.useDHCP = lib.mkForce false;
  networking.interfaces.br0.useDHCP = true;
```
### Notify maintainers

### Metadata
NixOS 22.05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198267
