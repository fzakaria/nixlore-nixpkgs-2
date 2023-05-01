From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cage: hangs on startup
Date: Mon, 01 May 2023 06:36:32 +0000
Message-ID: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After a reboot, cage does not appear to start the child process (and the screen keeps showing the systemd startup sequence)

`journalctl -u cage-tty1` shows just:
```
Apr 30 17:58:32 kiosk systemd[1]: Started cage-tty1.service.
Apr 30 17:58:32 kiosk (cage)[760]: pam_unix(cage:session): session opened for user kiosk(uid=1003) by kiosk(uid=0)
```
cage is running with only an `sd-pam` child:
```
kiosk        760  0.0  0.2  14524  7072 tty1     Ss+  Apr30   0:00 /nix/store/xampdc7k0lc1701pbmlk8v8mwmg1cfnl-cage-0.1.4/bin/cage -s -- /nix/store/gyfw7zcipy8chfdr7ckzir1gy8igsp3x-loop-video.sh
kiosk        825  0.0  0.0  21544  2944 tty1     S+   Apr30   0:00  \_ (sd-pam)
```
... but the files in /tmp are not created.

When I `kill <pid-of-cage>`, nothing happens.

When I `kill -9 <pid-of-cage>`, the screen goes blank.

When I then `systemctl start cage-tty1`, everything is started correctly.

### Steps To Reproduce

Configuration at https://codeberg.org/eicas/desktop-config/commit/ec03fcc15363466106af63079158d9dbb6b4142f (the video is placed manually)

This must be something weird with my setup since `./nixos/tests/cage.nix` is there, but I don't see it :shrug:

### Notify maintainers

/cc @matthewbauer @primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.git.fe2ecaf706a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229235
