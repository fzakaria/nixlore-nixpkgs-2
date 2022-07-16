From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: service is not marked as failed even when process panics/dies
Date: Sat, 16 Jul 2022 10:55:05 +0000
Message-ID: <181713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181713
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`syncthing.service` can panic/die and systemd still thinks the service exits successfully.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable syncthing: `services.syncthing.enable = true`.
2. Run out of disk space, syncthing panics and exits.
3. Run `systemctl status syncthing` to see that syncthing.service has deactivated _successfully_, even though it prints `panic: write x: no space left on device`.

### Expected behavior
I expect that when syncthing.service stops due to `no space left on device`, the service gets marked as failed.

### Additional context
I'm not sure what the exit code of syncthing is in this case (so perhaps this is an upstream issue after all), but NixOS has this syncthing.service snippet that might hide some errors:

```
SuccessExitStatus=2 3 4
```

Also, here's the syncthing.service log when it failed:
```
Jul 16 12:10:05 srv1 syncthing[468523]: panic: write x: no space left on device
Jul 16 12:10:05 srv1 syncthing[468523]: [monitor] 2022/07/16 12:10:05 WARNING: Panic detected, writing to "/var/lib/syncthing/.config/syncthing/panic-20220716-121005.log"
Jul 16 12:10:05 srv1 syncthing[468523]: [monitor] 2022/07/16 12:10:05 WARNING: Please check for existing issues with similar panic message at https://github.com/syncthing/syncthing/issues/
Jul 16 12:10:05 srv1 syncthing[468523]: [monitor] 2022/07/16 12:10:05 WARNING: If no issue with similar panic message exists, please create a new issue with the panic log attached
Jul 16 12:10:05 srv1 syncthing[468523]: [monitor] 2022/07/16 12:10:05 INFO: Reporting crash found in panic-20220716-121005.log (report ID ae844a36) ...
Jul 16 12:10:06 srv1 systemd[1]: syncthing.service: Deactivated successfully.
```

### Notify maintainers
@chkno @jokogr @peterhoeg @andrew-d 

### Metadata
NixOS 22.05 (commit 316b762).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181713
