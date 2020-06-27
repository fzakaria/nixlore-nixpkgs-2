From: "fb87" <fb87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra not able to start after upgrade to 20.03
Date: Sat, 27 Jun 2020 01:36:57 +0000
Message-ID: <91648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91648
X-GitHub-Login: fb87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've used channed 19.03, adding Hydra, `nixos-rebuild switch`, Hydra up and running normally, then today I try to upgrade to 20.03 then Hydra throws out error during init. Seem Postgres is not able to find `hydra` database.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-channel --add https://nixos.org/channels/nixos-20.03 nixos`
2. Add below config to /etc/nixos/configuration
```
services.hydra = {
    enable = true;
    hydraURL = "http://localhost:8080";
    notificationSender = "hydra@localhost";
    buildMachinesFiles = [];
    useSubstitutes = true;
};
```
3. run `nixos-rebuild switch --upgrade`

**Expected behavior**
Hydra should able to start

**Logfile**
```text
building Nix...
building the system configuration...
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-37DD\x2dB5B7.service, systemd-fsck@dev-disk-by\x2duuid-738e2c8c\x2dd79f\x2d406f\x2db700\x2dedf87a4da77b.service, systemd-fsck@dev-disk-by\x2duuid-cf8294db\x2d10c3\x2d4636\x2d96d8\x2da9dce35ca680.service
activating the configuration...
setting up /etc...
reloading user units for sddm...
reloading user units for dao...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
the following new units were started: hydra-check-space.timer, hydra-compress-logs.timer, hydra-send-stats.service, hydra-update-gc-roots.timer, postgresql.service
warning: the following units failed: hydra-init.service

● hydra-init.service
   Loaded: loaded (/nix/store/svz3jk7jb33xpr6ak0fm08ri4k0yklb1-unit-hydra-init.service/hydra-init.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2020-06-27 08:27:46 +07; 18ms ago
  Process: 9056 ExecStartPre=/nix/store/5hh3lrh1s12jz3incndk2jd3z3h57hrv-unit-script-hydra-init-pre-start (code=exited, status=2)
       IP: 0B in, 0B out
      CPU: 12ms

Jun 27 08:27:46 nixos-homenet systemd[1]: Starting hydra-init.service...
Jun 27 08:27:46 nixos-homenet sudo[9067]:     root : TTY=unknown ; PWD=/ ; USER=postgres ; COMMAND=/nix/store/r7rp3l138yby8yfs2afli490jvdvllkc-postgresql-11.7/bin/psql hydra
Jun 27 08:27:46 nixos-homenet sudo[9067]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
Jun 27 08:27:46 nixos-homenet 5hh3lrh1s12jz3incndk2jd3z3h57hrv-unit-script-hydra-init-pre-start[9056]: psql: FATAL:  database "hydra" does not exist
Jun 27 08:27:46 nixos-homenet sudo[9067]: pam_unix(sudo:session): session closed for user postgres
Jun 27 08:27:46 nixos-homenet systemd[1]: hydra-init.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Jun 27 08:27:46 nixos-homenet systemd[1]: hydra-init.service: Failed with result 'exit-code'.
Jun 27 08:27:46 nixos-homenet systemd[1]: Failed to start hydra-init.service.
warning: error(s) occurred while switching to the new configuration
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91648
