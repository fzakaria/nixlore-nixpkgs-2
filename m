From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard: Stopping service has no effect
Date: Sun, 16 May 2021 06:41:59 +0000
Message-ID: <123203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123203
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `systemctl stop wireguard-wg0.service` I still get

```
# netstat -anup | grep 51820
udp        0      0 0.0.0.0:51820           0.0.0.0:*                           -                   
udp6       0      0 :::51820                :::*                                -
```

So Wireguard is still running in the kernel, listening on the port.

I had to do `ip link set down dev wg0` to stop it and free the port.

I believe that `systemctl stop` should stop wireguard, and free the port.

---

These are the `journalctl -f` logs of the `stop` operation:

```
# systemctl stop wireguard-wg0.service 
Warning: Stopping wireguard-wg0.service, but it can still be activated by:
  wireguard-wg0.path
```

```
May 16 06:36:47 myhost systemd[1]: Stopping WireGuard Peer - wg0 - mypeerid_here...
May 16 06:36:47 myhost systemd[1]: wireguard-wg0-peer-mypeeriid_here.service: Succeeded.
May 16 06:36:47 myhost systemd[1]: Stopped WireGuard Peer - wg0 - mypeerid_here.
May 16 06:36:47 myhost systemd[1]: Stopping WireGuard Tunnel - wg0...
May 16 06:36:47 myhost avahi-daemon[1249]: Withdrawing workstation service for wg0.
May 16 06:36:48 myhost systemd[1]: wireguard-wg0.service: Succeeded.
May 16 06:36:48 myhost systemd[1]: Stopped WireGuard Tunnel - wg0.
May 16 06:36:48 myhost systemd[1]: Starting WireGuard Tunnel - wg0...
May 16 06:36:48 myhost systemd-udevd[61430]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
May 16 06:36:48 myhost systemd-udevd[61430]: Using default interface naming scheme 'v245'.
May 16 06:36:48 myhost systemd[1]: Finished WireGuard Tunnel - wg0.
May 16 06:36:48 myhost systemd[1]: Starting WireGuard Peer - wg0 - mypeerid_here...
May 16 06:36:48 myhost systemd[1]: Finished WireGuard Peer - wg0 - mypeerid_here.
```

As shown, the tunnel and peer services both immediately restart, thus effectively ignoring the user's request to `stop`.

## Technical details

On NixOS 20.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123203
