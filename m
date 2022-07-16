From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata package broken on recent master
Date: Sat, 16 Jul 2022 22:51:57 +0000
Message-ID: <181774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181774
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
on recent nixpkgs master `netdata` package does not work
```
systemctl status netdata.service 
× netdata.service - Real time performance monitoring
     Loaded: loaded (/etc/systemd/system/netdata.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2022-07-17 01:29:11 MSK; 18min ago
    Process: 30866 ExecStart=/nix/store/hnksimz3d93fsvksk6nvgzwksgrqyjsy-netdata-1.35.1/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf (code=killed, signal=TERM)
    Process: 30867 ExecStartPost=while [ $(netdatacli ping) != pong ]; do sleep 0.5; done (code=exited, status=203/EXEC)
   Main PID: 30866 (code=killed, signal=TERM)
         IP: 0B in, 0B out
        CPU: 23ms

июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 5.
июл 17 01:29:11 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Start request repeated too quickly.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:11 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
```
```
journalctl -r -u netdata.service
июл 17 01:29:11 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Start request repeated too quickly.
июл 17 01:29:11 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 5.
июл 17 01:29:11 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Control process exited, code=exited, status=203/EXEC
июл 17 01:29:11 sss-desktop systemd[30867]: netdata.service: Failed at step EXEC spawning while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[30867]: netdata.service: Failed to locate executable while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[1]: Starting Real time performance monitoring...
июл 17 01:29:11 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 4.
июл 17 01:29:11 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Control process exited, code=exited, status=203/EXEC
июл 17 01:29:11 sss-desktop systemd[30858]: netdata.service: Failed at step EXEC spawning while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[30858]: netdata.service: Failed to locate executable while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[1]: Starting Real time performance monitoring...
июл 17 01:29:11 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 3.
июл 17 01:29:11 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Control process exited, code=exited, status=203/EXEC
июл 17 01:29:11 sss-desktop systemd[30847]: netdata.service: Failed at step EXEC spawning while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[30847]: netdata.service: Failed to locate executable while: No such file or directory
июл 17 01:29:11 sss-desktop systemd[1]: Starting Real time performance monitoring...
июл 17 01:29:11 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:11 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 2.
июл 17 01:29:10 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:10 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:10 sss-desktop systemd[1]: netdata.service: Control process exited, code=exited, status=203/EXEC
июл 17 01:29:10 sss-desktop systemd[30835]: netdata.service: Failed at step EXEC spawning while: No such file or directory
июл 17 01:29:10 sss-desktop systemd[30835]: netdata.service: Failed to locate executable while: No such file or directory
июл 17 01:29:10 sss-desktop systemd[1]: Starting Real time performance monitoring...
июл 17 01:29:10 sss-desktop systemd[1]: Stopped Real time performance monitoring.
июл 17 01:29:10 sss-desktop systemd[1]: netdata.service: Scheduled restart job, restart counter is at 1.
июл 17 01:29:10 sss-desktop systemd[1]: Failed to start Real time performance monitoring.
июл 17 01:29:10 sss-desktop systemd[1]: netdata.service: Failed with result 'exit-code'.
июл 17 01:29:10 sss-desktop systemd[1]: netdata.service: Control process exited, code=exited, status=203/EXEC
июл 17 01:29:10 sss-desktop systemd[30792]: netdata.service: Failed at step EXEC spawning while: No such file or directory
июл 17 01:29:10 sss-desktop systemd[30792]: netdata.service: Failed to locate executable while: No such file or directory
июл 17 01:29:10 sss-desktop systemd[1]: Starting Real time performance monitoring...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-channel --update
2. nixos-rebuild switch

### Expected behavior
netdata service should work as expected

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"home-manager, nixos, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small"`
 - channels(sss): `"home-manager, nixos, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-21.05-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181774
