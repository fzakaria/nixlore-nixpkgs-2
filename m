From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Second Interface (wlp3s0) does not have external connectivity.
Date: Thu, 24 Feb 2022 03:27:21 +0000
Message-ID: <161610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161610
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A wired connection (enp0s10) works well until a wireless connection managed by wpa_supplicant (wlp3s0) is added.

1. Firstly the wireless seems to automatically get priority, 
2. Outward connections are blocked by the firewall on that interface.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Using the wpa_supplicant to manage a wireless interface, in addition to the existing wired interface.
2. ssh router -B wlp3s0 -vvv 
```
debug1: Connecting to router [10.11.12.1] port 22.
debug3: set_sock_tos: set socket 3 IP_TOS 0x48
debug1: ssh_create_socket: bound to 10.11.12.6

$> netstat -an | grep 10.11.12.1
tcp        0      1 10.11.12.6:46339        10.11.12.1:22           SYN_SENT
```
### Additional context
A working configuration
```
  # prioritise wired over wireless
  networking.dhcpcd.extraConfig = ''

      interface enp0s10
      metric 100

      interface wlp3s0
      metric 200
    '';
  networking.firewall.enable = true;
  networking.firewall.interfaces."wlp3s0" = { allowedTCPPorts = [22]; };
  networking.firewall.checkReversePath = false;
```
### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.22, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161610
