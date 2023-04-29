From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Sat, 29 Apr 2023 11:10:38 +0000
Message-ID: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I did a nixos-rebuild switch on a nixosConfiguration in a flake that was updated from 9a6aabc4 to 937a9d1e and experienced the following error on activation. SSH is also broken as a result of this, which means I cannot ssh into the machine to rollback.

```
-dir@1000.service, user@1000.service
activating the configuration...
setting up /etc...
restarting systemd...
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libdl.so.2)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/librt.so.1)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libpthread.so.0)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/vmpna0kmb9yqar5snq7wk0lv80a1572r-gcc-12.2.0-lib/lib/libstdc++.so.6)
reloading user units for deploy...
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libdl.so.2)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/librt.so.1)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libpthread.so.0)
/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/systemctl: /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/vmpna0kmb9yqar5snq7wk0lv80a1572r-gcc-12.2.0-lib/lib/libstdc++.so.6)
Job for nixos-activation.service failed because the control process exited with error code.
See "systemctl --user status nixos-activation.service" and "journalctl --user -xeu nixos-activation.service" for details.
setting up tmpfiles
'/nix/store/0gs0yxyal82gs9rxpr14xmzph886ayag-system-path/bin/busctl --json=short call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager ListUnitsByNames as 1 -- reload-systemd-vconsole-setup.service' exited with value 1 at /nix/store/5xdn2namwr7wzzk4yahjhdx7lw1cqxpy-nixos-system-nixSense-23.05.20230428.937a9d1/bin/switch-to-configuration line 140.
warning: error(s) occurred while switching to the new configuration
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228899
