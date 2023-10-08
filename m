From: "eugeneia" <eugeneia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: honk-initdb.service prevents honk.service from starting
Date: Sun, 08 Oct 2023 11:13:34 +0000
Message-ID: <257070.c1752000837@nixpkgs.nixlore.dev>
In-Reply-To: <257070@nixpkgs.nixlore.dev>
References: <257070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257070#issuecomment-1752000837
X-GitHub-Login: eugeneia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The condition seems to work but the issue remains?
```
$ sudo systemctl status honk-initdb.service
○ honk-initdb.service - Honk server database setup
     Loaded: loaded (/etc/systemd/system/honk-initdb.service; enabled; preset: enabled)
     Active: inactive (dead) since Sun 2023-10-08 04:42:37 CEST; 8h ago
   Duration: 1w 1d 17h 29.003s
  Condition: start condition unmet at Sun 2023-10-08 13:11:50 CEST; 16s ago
             └─ ConditionPathExists=!/var/lib/honk/honk.db was not met
   Main PID: 4075010 (code=exited, status=0/SUCCESS)
        CPU: 3.213s

Oct 08 04:42:37 breiberg systemd[1]: honk-initdb.service: Deactivated successfully.
Oct 08 04:42:37 breiberg systemd[1]: Stopped Honk server database setup.
Oct 08 04:42:37 breiberg systemd[1]: honk-initdb.service: Consumed 3.213s CPU time.
Oct 08 04:42:44 breiberg systemd[1]: Honk server database setup was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/honk/ho
```

```
breiberg$ sudo systemctl status honk.service
○ honk.service - Honk server
     Loaded: loaded (/etc/systemd/system/honk.service; enabled; preset: enabled)
     Active: inactive (dead) since Sun 2023-10-08 04:42:37 CEST; 8h ago
   Duration: 1w 1d 16h 55min 51.430s
   Main PID: 6775 (code=exited, status=0/SUCCESS)
        CPU: 10min 39.537s

Oct 08 13:06:17 breiberg systemd[1]: honk.service: Job honk.service/start failed with result 'dependency'.
Oct 08 13:09:40 breiberg systemd[1]: honk.service: Bound to unit honk-initdb.service, but unit isn't active.
Oct 08 13:09:40 breiberg systemd[1]: Dependency failed for Honk server.
```
