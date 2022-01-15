From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clamd fails to start at boot when no internet acces (like wifi no logged in yet)
Date: Sat, 15 Jan 2022 17:27:23 +0000
Message-ID: <155131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155131
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When enabling the services `clamav.daemon` and `clamav.updater` and the system is relying on wifi managed by networkmanager, freshclam will fails to get the database signature and then clamav will refuse to start because freshclam is in failed state.

When using ethernet connection, internet connection is working at boot time, before an user log in and freshclam doesn't fail. I suspect if you configure wifi without networkmanager it would also work fine because there would be no delay for connecting.

### Steps To Reproduce
Steps to reproduce the behavior:

```
  services.clamav.daemon.enable = true; 
  services.clamav.updater.enable = true;
  networking.networkmanager.enable = true;
```

```
solene@t470 ~> systemctl status clamav-daemon.service
○ clamav-daemon.service - ClamAV daemon (clamd)
     Loaded: loaded (/etc/systemd/system/clamav-daemon.service; enabled; vendor preset: enabled)
     Active: inactive (dead)

janv. 15 18:08:43 t470 systemd[1]: Dependency failed for ClamAV daemon (clamd).
janv. 15 18:08:43 t470 systemd[1]: clamav-daemon.service: Job clamav-daemon.service/start failed with result 'dependency'.
```

```
solene@t470 ~ [3]> systemctl status clamav-freshclam.service 
× clamav-freshclam.service - ClamAV virus database updater (freshclam)
     Loaded: loaded (/etc/systemd/system/clamav-freshclam.service; linked; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sat 2022-01-15 18:08:43 CET; 11min ago
TriggeredBy: ● clamav-freshclam.timer
    Process: 735 ExecStartPre=/nix/store/fi10zgpfgb0f8j5xhdavrj2jcr9v05wk-unit-script-clamav-freshclam-pre-start/bin/clamav-freshclam-pre-start (code=exited, status=0/SUCCESS)
    Process: 772 ExecStart=/nix/store/i5z8cvv4jl2v3jd4pii035g18snzw4lw-clamav-0.103.3/bin/freshclam (code=exited, status=11)
   Main PID: 772 (code=exited, status=11)
         IP: 0B in, 158B out
        CPU: 44ms

janv. 15 18:08:43 t470 freshclam[772]: WARNING: Failed to get daily database version information from server: https://database.clamav.net
janv. 15 18:08:43 t470 freshclam[772]: ERROR: check_for_new_database_version: Failed to find daily database using server https://database.clamav.net.
janv. 15 18:08:43 t470 freshclam[772]: Giving up on https://database.clamav.net...
janv. 15 18:08:43 t470 freshclam[772]: ERROR: Update failed for database: daily
janv. 15 18:08:43 t470 freshclam[772]: ERROR: Database update process failed: HTTP GET failed
janv. 15 18:08:43 t470 freshclam[772]: ERROR: Update failed.
janv. 15 18:08:43 t470 systemd[1]: clamav-freshclam.service: Main process exited, code=exited, status=11/n/a
janv. 15 18:08:43 t470 systemd[1]: clamav-freshclam.service: Failed with result 'exit-code'.
janv. 15 18:08:43 t470 systemd[1]: Failed to start ClamAV virus database updater (freshclam).
janv. 15 18:08:43 t470 systemd[1]: clamav-freshclam.service: Consumed 44ms CPU time, received 0B IP traffic, sent 158B IP traffic.
```

if I restart freshclam and then clamav, both services work fine until reboot.

### Expected behavior

clamav and freshclam service should be running, or at least try to restart automatically.

### Notify maintainers

@robberer @qknight @fpletz @globin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre346004.5aaed40d22f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155131
