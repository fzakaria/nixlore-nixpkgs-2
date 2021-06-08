From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq unable to restart after nixos-rebuild switch
Date: Tue, 08 Jun 2021 08:07:08 +0000
Message-ID: <126177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126177
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ever since I upgraded to `21.05` I've been having issues with [my dnsmasq setup](https://github.com/jakubgs/nixos-config/blob/master/roles/dnsmasq.nix) because the `dnsmasq` service fails to restart:
```
Jun 08 09:51:45 caspair systemd[1]: Starting Dnsmasq Daemon...
Jun 08 09:51:45 caspair dnsmasq-pre-start[395185]: dnsmasq: syntax check OK.
Jun 08 09:51:46 caspair dnsmasq[395186]: dnsmasq: failed to create listening socket for port 53: Address already in use
Jun 08 09:51:46 caspair dnsmasq[395186]: failed to create listening socket for port 53: Address already in use
Jun 08 09:51:46 caspair dnsmasq[395186]: FAILED to start up
Jun 08 09:51:46 caspair systemd[1]: dnsmasq.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Jun 08 09:51:46 caspair systemd[1]: dnsmasq.service: Failed with result 'exit-code'.
Jun 08 09:51:46 caspair systemd[1]: Failed to start Dnsmasq Daemon.
Jun 08 09:51:46 caspair systemd[1]: dnsmasq.service: Scheduled restart job, restart counter is at 5.
Jun 08 09:51:46 caspair systemd[1]: Stopped Dnsmasq Daemon.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Use [my configuration](https://github.com/jakubgs/nixos-config/blob/master/roles/dnsmasq.nix)
2. Use `nixos-rebuild switch`
3. See `dnsmasq` service fail to restart

**Expected behavior**
It restarts.

**Additional context**
This is the interesting part. Before I run `nixos-rebuild switch` I can see it listening on `0 0.0.0.0:53`:
```
 > sudo netstat -lpnt | grep 53
tcp        0      0 0.0.0.0:53              0.0.0.0:*               LISTEN      6771/dnsmasq  
```
But after `nixos-rebuild switch` it changes PID and now listens on the `virbr0` interface used by `libvirtd`:
```
 > sudo netstat -lpnt | grep 53
tcp        0      0 192.168.122.1:53        0.0.0.0:*               LISTEN      394601/dnsmasq
```
And the only way to fix this is to kill it:
```
 > sudo killall dnsmasq

 > sudo netstat -lpnt | grep 53

```
And then manually restart the service:
```
 > sudo systemctl restart dnsmasq
```

**Notify maintainers**
@eelco @fpletz @globin

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.804.5de44c15758, nixos-unstable-21.05pre282432.311ceed827f"`
 - channels(sochan): `"nixos-20.09.3157.95ce0f52ec1, nixos-unstable-21.05pre270342.64b46178838"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
module: dnsmasq
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126177
