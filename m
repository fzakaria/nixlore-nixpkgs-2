From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shutdown hangs for ~ 90s waiting for s6-svscan
Date: Tue, 26 Jul 2022 04:02:13 +0000
Message-ID: <182916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182916
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On shutdown/reboot, the system hangs for ~ 90s with the message:

```
systemd-shutdown[1]: Waiting for process:  XXXX [s6-svscan]
```

Immediately after 90s there's a message re `watchdog` and then my system powers off/reboots.

### Steps To Reproduce

```
$ sudo systemctl reboot
```

### Expected behavior

After drives are unmounted, I expect shutdown to be fast, not take another 90s.  The rest of the shutdown only takes ~ 2s.

### Additional context

I have docker and virtualization running; not sure if that has anything to do with it.

Here's what journalctl reports:

```
Jul 25 20:42:32 monolith systemd[1]: Finished System Reboot.
Jul 25 20:42:32 monolith systemd[1]: Reached target System Reboot.
Jul 25 20:42:32 monolith systemd[1]: Shutting down.
Jul 25 20:42:32 monolith systemd[1]: Using hardware watchdog 'iTCO_wdt', version 0, device /dev/watchdog0
Jul 25 20:42:32 monolith systemd[1]: Watchdog running with a timeout of 10min.
Jul 25 20:42:32 monolith kernel: watchdog: watchdog0: watchdog did not stop!
Jul 25 20:42:32 monolith systemd-shutdown[1]: Using hardware watchdog 'iTCO_wdt', version 0, device /dev/watchdog0
Jul 25 20:42:32 monolith systemd-shutdown[1]: Watchdog running with a timeout of 10min.
Jul 25 20:42:32 monolith systemd-shutdown[1]: Syncing filesystems and block devices.
Jul 25 20:42:32 monolith systemd-shutdown[1]: Sending SIGTERM to remaining processes...
Jul 25 20:42:32 monolith systemd-journald[618]: Journal stopped
```

I believe the 90s hang happens *after* the last message.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11pre393800.e494a908e88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(zukerman): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182916
