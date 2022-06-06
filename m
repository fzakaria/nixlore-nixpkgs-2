From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkmanager lauch dnsmasq frequently after updated to 22.05
Date: Mon, 06 Jun 2022 13:49:35 +0000
Message-ID: <176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176554
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
This is my configuration.nix：https://pastebin.com/84UPGApf
and my dnsmasq.conf ：https://pastebin.com/SNY7RcLY
### Expected behavior
no warning and dnsmasq works

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

● NetworkManager.service - Network Manager
     Loaded: loaded (/etc/systemd/system/NetworkManager.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/6bvcmw190m267imv8pc7j8sskcvbq5cf-system-units/NetworkManager.service.d
             └─NetworkManager-ovs.conf, overrides.conf
     Active: active (running) since Mon 2022-06-06 21:31:40 CST; 11min ago
       Docs: man:NetworkManager(8)
   Main PID: 15818 (NetworkManager)
         IP: 54.3K in, 42.4K out
         IO: 0B read, 384.0K written
      Tasks: 5 (limit: 14243)
     Memory: 57.0M
        CPU: 16min 45.085s
     CGroup: /system.slice/NetworkManager.service
             ├─15736 /nix/store/rs7ykqqfvd1r5vdc9kg6hw2ka5a5gwxp-dnsmasq-2.86/bin/dnsmasq --no-resolv --keep-in-foreground --no-hosts --bind-interfaces --pid-file=/var/run/NetworkManager/dnsmasq.pid --listen-address=127.0.0.1 --cache-size=400 --clear-on-reload --conf-file=/dev/null --proxy-dnssec --enable-dbus=org.freedesktop.NetworkManager.dnsmasq --conf-dir=/etc/NetworkManager/dnsmasq.d
             ├─15818 /nix/store/qg65hz5k9y1zyp9kby16x6pzslgyx5n5-networkmanager-1.38.0/sbin/NetworkManager --no-daemon
             └─17721 /nix/store/rs7ykqqfvd1r5vdc9kg6hw2ka5a5gwxp-dnsmasq-2.86/bin/dnsmasq --no-resolv --keep-in-foreground --no-hosts --bind-interfaces --pid-file=/var/run/NetworkManager/dnsmasq.pid --listen-address=127.0.0.1 --cache-size=400 --clear-on-reload --conf-fil>

Jun 06 21:36:01 prehonor NetworkManager[15818]: <warn>  [1654522561.0360] dnsmasq[541d5211b9fdaa24]: timeout waiting for dnsmasq to appear on D-Bus
Jun 06 21:36:01 prehonor NetworkManager[15818]: <warn>  [1654522561.0380] dnsmasq: spawn: dnsmasq process 16707 exited with error: Other problem (5)
Jun 06 21:36:11 prehonor NetworkManager[15818]: <warn>  [1654522571.0423] dnsmasq[541d5211b9fdaa24]: timeout waiting for dnsmasq to appear on D-Bus
Jun 06 21:36:11 prehonor NetworkManager[15818]: <warn>  [1654522571.0454] dnsmasq: spawn: dnsmasq process 16731 exited with error: Other problem (5)
Jun 06 21:36:21 prehonor NetworkManager[15818]: <warn>  [1654522581.0501] dnsmasq[541d5211b9fdaa24]: timeout waiting for dnsmasq to appear on D-Bus
Jun 06 21:36:21 prehonor NetworkManager[15818]: <warn>  [1654522581.0520] dnsmasq: spawn: dnsmasq process 16750 exited with error: Other problem (5)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.538.d9794b04bff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176554
