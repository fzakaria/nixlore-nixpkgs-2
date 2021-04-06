From: "alekna" <alekna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/docker: when enabled, net.ipv4.conf.default.forwarding not set to 1
Date: Tue, 06 Apr 2021 10:54:39 +0000
Message-ID: <118656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118656
X-GitHub-Login: alekna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upon enabling docker via `virtualisation.docker.enable = true` sysctl.d is not updated to allow IP forwarding which is required by containers to communicate with outside world.

**To Reproduce**
Steps to reproduce the behavior:
1. configure `virtualisation.docker.enable = true`
2.  ``` # nixos-rebuild switch```
This will get `dockerd` up and running with `net.ipv4.conf.default.forwarding` set to `1` which in my understanding is set by the `dockerd` itself.
3. reload `systemd-sysctl` to re-apply system-wide sysctl settings and check `net.ipv4.conf.all.forwarding`
```
# systemctl restart systemd-sysctl
# sysctl net.ipv4.conf.default.forwarding
net.ipv4.conf.default.forwarding = 0
```
By now your bridge-mode docker containers lost connectivity.

**Expected behavior**
I expect `virtualisation/docker.nix` to override relevant `boot.kernel.sysctl` values. Something like this:
```
boot = {
  kernel.sysctl = {
    "net.ipv4.conf.all.forwarding" = mkOverride 99 true;
    "net.ipv4.conf.default.forwarding" = mkOverride 99 true;
  }
}
```

**Additional context**
I discovered this problem when applying other sysctl values on a running system without a reboot.

**Notify maintainers**
@ryneeverett @bachp @rasendubi 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3732.91b77fe6942 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3732.91b77fe6942"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118656
