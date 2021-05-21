From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mount-pstore.service error on nixos-rebuild switch
Date: Fri, 21 May 2021 10:58:12 +0000
Message-ID: <123888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123888
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #85073 landed, `nixos-rebuild switch` errors as:
```
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for intj...
setting up tmpfiles
reloading the following units: dbus.service
warning: the following units failed: mount-pstore.service

● mount-pstore.service
     Loaded: loaded (/nix/store/rszfkvs6jjz6xi2016n48aay23a5n75m-unit-mount-pstore.service/mount-pstore.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Fri 2021-05-21 07:52:54 -03; 133ms ago
    Process: 7021 ExecStart=/nix/store/5kw5x24rbwv8gp2mgr75vd0i4nkp2zvz-util-linux-2.36.2-bin/bin/mount -t pstore -o nosuid,noexec,nodev pstore /sys/fs/pstore (code=exited, status=32)
   Main PID: 7021 (code=exited, status=32)
         IP: 0B in, 0B out
        CPU: 10ms

mai 21 07:52:54 k1 systemd[1]: Starting mount-pstore.service...
mai 21 07:52:54 k1 mount[7021]: mount: /sys/fs/pstore: pstore already mounted on /sys/fs/pstore.
mai 21 07:52:54 k1 systemd[1]: mount-pstore.service: Main process exited, code=exited, status=32/n/a
mai 21 07:52:54 k1 systemd[1]: mount-pstore.service: Failed with result 'exit-code'.
mai 21 07:52:54 k1 systemd[1]: Failed to start mount-pstore.service.
warning: error(s) occurred while switching to the new configuration
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123888
