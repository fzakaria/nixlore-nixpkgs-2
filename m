From: "eugeneia" <eugeneia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: honk-initdb.service prevents honk.service from starting
Date: Sun, 24 Sep 2023 10:52:16 +0000
Message-ID: <257070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257070
X-GitHub-Login: eugeneia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
honk-initdb.service attempts tu run even though honk.db already exists, causing it to fail and prevent honk.service from starting.

### Steps To Reproduce
`systemctl restart honk.service`

### Expected behavior
I think honk-initdb.service is supposed to be skipped since honk.db already exists?

### Screenshots
```
warning: the following units failed: honk-initdb.service

× honk-initdb.service - Honk server database setup
     Loaded: loaded (/etc/systemd/system/honk-initdb.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2023-09-24 12:45:12 CEST; 1min 31s ago
   Duration: 3d 15h 5min 32.735s
    Process: 1202553 ExecStart=/nix/store/v32vkxivqiwcfj3mq28zzipglmmwwqqa-honk-initdb-script/bin/honk-initdb-script (code=exited, status=1/FAILURE)
   Main PID: 1202553 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 78ms

Sep 24 12:45:12 breiberg systemd[1]: Starting Honk server database setup...
Sep 24 12:45:12 breiberg honk-initdb-script[1202561]: 2023/09/24 12:45:12 /var/lib/honk/honk.db already exists
Sep 24 12:45:12 breiberg systemd[1]: honk-initdb.service: Main process exited, code=exited, status=1/FAILURE
Sep 24 12:45:12 breiberg systemd[1]: honk-initdb.service: Failed with result 'exit-code'.
Sep 24 12:45:12 breiberg systemd[1]: Failed to start Honk server database setup.
warning: error(s) occurred while switching to the new configuration
breiberg$ sudo ls -l /var/lib/honk/honk.db
-rw-r--r-- 1 64347 64347 626688 Sep 23 17:24 /var/lib/honk/honk.db
```

### Notify maintainers

@drupol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11pre527911.e35dcc04a385`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(max): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257070
