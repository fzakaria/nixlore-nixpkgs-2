From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system instability after updating systems
Date: Sat, 12 Dec 2020 21:34:43 +0000
Message-ID: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I updated 6 system to the latest staging commit to get openssl 1.1.1i yesterday.
Shortly after that these systems started being reported as down by monitoring every few hours. I could ssh into them but the systemd process wouldn't respond ("reboot" or "systemctl" didn't work for example). See the logs below.
I then downgraded again to latest master today, but the same thing kept happening on all 6 servers.

This is the hardware. It's all rented from Hetzner Online.
2x Intel(R) Core(TM) i7-8700 CPU / MSI Z370 GAMING PLUS
4x Intel(R) Core(TM) i9-9900K CPU @ 3.60GHz / Gigabyte B360 HD3P-LM

**To Reproduce**
Steps to reproduce the behavior:
I am not sure if this can be reproduced reliably. If you rent a server with i7-8700 or i9-9900K from Hetzner try upgrading your system to latest master and see what happens.

**Expected behavior**
The system should not crash.

**Screenshots**
```
[ 1991.670981] show_signal_msg: 39 callbacks suppressed
[ 1991.670983] type1[13843]: segfault at fffffffffffffffe ip 0000000000401625 sp 00007fffffffa8f0 error 5 in type1[401000+2000]
[ 1991.670987] Code: fa ff ff 48 c7 05 2f 3a 00 00 00 00 00 00 eb dd 0f 1f 44 00 00 48 63 05 2d 3a 00 00 48 8b 15 2a 3a 00 00 41 54 55 48 89 fd 53 <80> 7c 02 fe 0d 49 89 c4 75 0e 41 83 ec 01 44 89 25 0a 3a 00 00 49
[ 1991.758554] type1[13854]: segfault at fffffffffffffffe ip 0000000000401625 sp 00007fffffffa8f0 error 5 in type1[401000+2000]
[ 1991.758558] Code: fa ff ff 48 c7 05 2f 3a 00 00 00 00 00 00 eb dd 0f 1f 44 00 00 48 63 05 2d 3a 00 00 48 8b 15 2a 3a 00 00 41 54 55 48 89 fd 53 <80> 7c 02 fe 0d 49 89 c4 75 0e 41 83 ec 01 44 89 25 0a 3a 00 00 49
```
```
[  574.515888] show_signal: 37 callbacks suppressed
[  574.515891] traps: gjs-console[22290] trap int3 ip:7ffff7de3bf5 sp:7fffffff2730 error:0 in libglib-2.0.so.0.6600.3[7ffff7da9000+85000]
[  575.103587] traps: gjs-console[22936] trap int3 ip:7ffff7de3bf5 sp:7fffffff2980 error:0 in libglib-2.0.so.0.6600.3[7ffff7da9000+85000]
[  575.186718] traps: gjs-console[22966] trap int3 ip:7ffff7de3bf5 sp:7fffffff2710 error:0 in libglib-2.0.so.0.6600.3[7ffff7da9000+85000]
[ 2063.395936] traps: systemd[1] general protection fault ip:557329718d71 sp:7ffe90d66100 error:0 in systemd[557329694000+cf000]
```
```
[mil@build-worker-04:~]$ systemctl
Failed to list units: Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)

[mil@build-worker-04:~]$
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.14, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - nixpkgs: `/etc/src/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- systemd
- glib
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106791
