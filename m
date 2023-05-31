From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 01:11:36 +0000
Message-ID: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the Tailscale service (setting `services.tailscale.enable = true`), the daemon fails to start:
```
systemd[1]: Starting Tailscale node agent...
tailscaled[1681]: logtail started
tailscaled[1681]: Program starting: v1.40.1, Go 1.20.4: []string{"/nix/store/favyr7g7rx93f3yisxdvkq1ciip4samw-tailscale-1.40.1/bin/tailscaled", "--cleanup"}
tailscaled[1681]: LogID: xxx
tailscaled[1681]: logpolicy: using $STATE_DIRECTORY, "/var/lib/tailscale"
tailscaled[1681]: dns: ResolvConfMode error: dial unix /var/run/dbus/system_bus_socket: connect: no such file or directory
tailscaled[1681]: dns: [rc=resolved nm=no resolv-conf-mode=error ret=systemd-resolved]
tailscaled[1681]: dns: using "systemd-resolved" mode
tailscaled[1681]: creating dns cleanup: route ip+net: no such network interface
tailscaled[1681]: flushing log.
tailscaled[1681]: logger closing down
tailscaled[1707]: logtail started
tailscaled[1707]: Program starting: v1.40.1, Go 1.20.4: []string{"/nix/store/favyr7g7rx93f3yisxdvkq1ciip4samw-tailscale-1.40.1/bin/tailscaled", "--state=/var/lib/tailscale/tailscaled.state", "--socket=/run/tailscale/tailscaled.sock", "--port=41641", "--tun", "tailscale0"}
tailscaled[1707]: LogID: xxx
tailscaled[1707]: logpolicy: using $STATE_DIRECTORY, "/var/lib/tailscale"
tailscaled[1707]: wgengine.NewUserspaceEngine(tun "tailscale0") ...
tailscaled[1707]: Linux kernel version: 6.1.29
systemd[1]: Started Tailscale node agent.
tailscaled[1707]: is CONFIG_TUN enabled in your kernel? `modprobe tun` failed with:
tailscaled[1707]: wgengine.NewUserspaceEngine(tun "tailscale0") error: tstun.New("tailscale0"): CreateTUN("tailscale0") failed; /dev/net/tun does not exist
tailscaled[1707]: flushing log.
tailscaled[1707]: logger closing down
tailscaled[1707]: getLocalBackend error: createEngine: tstun.New("tailscale0"): CreateTUN("tailscale0") failed; /dev/net/tun does not exist
systemd[1]: tailscaled.service: Main process exited, code=exited, status=1/FAILURE
```

If I `sudo modprobe tun`, the issue expectedly goes away (because Tailscale couldn't do it itself because `/sbin/modprobe` doesn't exist).

(There's also the peculiar `creating dns cleanup: route ip+net: no such network interface` line, but I'm not sure if that's an actual issue or not.)

I presume we just need to set `boot.kernelModules = [ "tun" ]`, but how am I the first one to have run into this issue? 😄 

Considering that, I think there may be more at play. I just don't know what.

### Steps To Reproduce
Steps to reproduce the behavior:

```nix
networking.useNetworkd = true;
services.tailscale.enable = true;
```

### Expected behavior
It should work without having to manually `modprobe tun`.

### Notify maintainers

@danderson @martinbaillie @twitchyliquid64 @06kellyjac

### Metadata
Nixpkgs 3005f20ce0aaa58169cdee57c8aa12e5f1b6e1b3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235098
