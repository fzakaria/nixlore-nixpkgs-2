From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale doesn't work when cross-compiled (for armv6/raspi0)
Date: Sat, 30 Jan 2021 03:53:13 +0000
Message-ID: <111251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111251
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am building a raspberry pi zero sd card and cross compiling the system.

tailscale 1.4.0 fails to start-up with `Exec format error`:
```
-- Boot 9835287340dc40e69c000353db1670ff --
Jan 01 00:00:27 rpizero1 systemd[580]: tailscaled.service: Failed to execute /nix/store/z13kx5i55z15jr4l71hmrrp2h3nrsayz-tailscale-1.4.0-armv6l-unknown-linux-gnueabihf/bin/tailscaled: Exec format error
Jan 01 00:00:27 rpizero1 systemd[580]: tailscaled.service: Failed at step EXEC spawning /nix/store/z13kx5i55z15jr4l71hmrrp2h3nrsayz-tailscale-1.4.0-armv6l-unknown-linux-gnueabihf/bin/tailscaled: Exec format error
Jan 01 00:00:27 rpizero1 systemd[1]: tailscaled.service: Control process exited, code=exited, status=203/EXEC
Jan 01 00:00:27 rpizero1 systemd[1]: tailscaled.service: Failed with result 'exit-code'.
Jan 01 00:00:27 rpizero1 systemd[1]: Failed to start Tailscale node agent.
```

**To Reproduce**
Steps to reproduce the behavior:
```
    nixpkgs.crossSystem = lib.systems.examples.raspberryPi;
    services.tailscale.enable = true;
```

Build, boot the system.

Maybe this is because of how the wrapper is built?

**Notify maintainers**
cc: @danderson @martinbaillie (tailscale module/pkg maintainers)


**Metadata**
This is on `nixos-unstable-small`: b43756e22b3128f9415fdcd954a5b1e3b865680a

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tailscale
# a list of nixos modules affected by the problem
module: tailscale
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111251
