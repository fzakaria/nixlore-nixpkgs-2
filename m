From: "tavi-vi" <tavi-vi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex.service always coredumps when stopped
Date: Tue, 17 May 2022 02:49:38 +0000
Message-ID: <173338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173338
X-GitHub-Login: tavi-vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every time the `plex.service` systemd service is stopped, it coredumps. It does this because the service is set to send SIGQUIT, which looks like it was changed to do in #24900.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.plex.enable = true;`
2. run `systemctl stop plex`
3. run `systemctl status plex`, and check the exit code and logs

### Expected behavior
The plex service should be terminated with sigterm and systemd should consider it to have exited successfully.

### Additional context
This was originally done to prevent database corruption, but doing my own tests, by running `systemctl start plex ; sleep 20 ; systemctl kill --signal=SIGTERM plex` repeatedly, it doesn't seem like plex corrupts the database, it still functions as expected, and the logs (jouralctl and `plex/Plex Media Server/Logs/PMS Plugin Logs/com.plexapp.system.log`) don't reveal any unusual errors. I think at this point, it's probably safer to kill plex with SIGTERM than SIGQUIT.

I'd appreciate input from @pjones, if you remember what specifically the original problem was. If we can't switch back to using the default SIGTERM stop signal, maybe we could add a `SuccessExitStatus` to the service so it doesn't show as failed when it's stopped.

### Notify maintainers
@pjones
@thoughtpolice
@Forkk
@MayNiklas
@maxeaubrey

### Metadata

```console
[tavi@daemons:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173338
