From: "DeskworkTrickster" <DeskworkTrickster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The protonvpn-cli reconnect service fails on start
Date: Tue, 19 Jul 2022 09:28:18 +0000
Message-ID: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071
X-GitHub-Login: DeskworkTrickster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `protonvpn_reconnect.service` fails on start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to tart the `protonvpn_reconnect.service`

### Expected behavior
`protonvpn_reconnect.service` starts without errors.

### Additional context
Jul 19 07:57:25 nixos-fw135 systemd[1353]: Started Proton VPN Reconnector.
Jul 19 07:57:25 nixos-fw135 python3.10[77587]: Traceback (most recent call last):
Jul 19 07:57:25 nixos-fw135 python3.10[77587]:   File "/nix/store/dlcmn14jm9xj06mj5igb7db862q2hi90-python3.10-protonvpn-nm-lib-3.10.0/lib/python3.10/site-packages/protonvpn_nm_lib/daemon/dbus_daemon_reconnector.py", line 3, in <module>
Jul 19 07:57:25 nixos-fw135 python3.10[77587]:     import dbus
Jul 19 07:57:25 nixos-fw135 python3.10[77587]: ModuleNotFoundError: No module named 'dbus'
Jul 19 07:57:26 nixos-fw135 systemd[1353]: protonvpn_reconnect.service: Main process exited, code=exited, status=1/FAILURE
Jul 19 07:57:26 nixos-fw135 systemd[1353]: protonvpn_reconnect.service: Failed with result 'exit-code'.

### Notify maintainers
@WolfangAukang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182071
