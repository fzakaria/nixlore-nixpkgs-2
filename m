From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 05 Mar 2022 01:24:28 +0000
Message-ID: <162063.c1059640177@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059640177
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think this is getting ready.
 - I've updated all descriptions and release notes, should be clear paths/extraConfig are going away in the future
 - I've also added the logrotate-checkconfig service I was thinking of, so we have:
   - basic syntax errors caughts at build time (which I left because it's better to catch what we can early)
   - environment-dependant errors (e.g. trying to use a non-existing users, or nomissingok files missing) caught on configuration switch:
```
# /nix/store/rbjhsv675qjwbgiprj35zih6mq0r8xfd-nixos-system-failingMachine-22.05pre-git/bin/switch-to-configuration test
starting the following units: logrotate-checkconf.service, nscd.service
Job for logrotate-checkconf.service failed because the control process exited with error code.
See "systemctl status logrotate-checkconf.service" and "journalctl -xeu logrotate-checkconf.service" for details.
warning: the following units failed: logrotate-checkconf.service

× logrotate-checkconf.service - Logrotate configuration check
     Loaded: loaded (/etc/systemd/system/logrotate-checkconf.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sat 2022-03-05 01:21:06 UTC; 183ms ago
    Process: 1056 ExecStart=/nix/store/bifjan2fvp6k9p3jk4fyv1bykynsj623-logrotate-3.19.0/sbin/logrotate --debug /nix/store/dhd40ayh0wpqzzr6rwgmpdavfq7awr7w-logrotate.conf (code=exited, status=1/FAILURE)
   Main PID: 1056 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 2ms

Mar 05 01:21:06 failingMachine logrotate[1056]: error: /nix/store/dhd40ayh0wpqzzr6rwgmpdavfq7awr7w-logrotate.conf:2 unknown user 'notarealuser'
Mar 05 01:21:06 failingMachine logrotate[1056]: Reading state from file: /var/lib/logrotate.status
Mar 05 01:21:06 failingMachine logrotate[1056]: state file /var/lib/logrotate.status does not exist
Mar 05 01:21:06 failingMachine logrotate[1056]: Allocating hash table for state file, size 64 entries
Mar 05 01:21:06 failingMachine logrotate[1056]: Handling 0 logs
Mar 05 01:21:06 failingMachine systemd[1]: Failed to start Logrotate configuration check.
Mar 05 01:21:06 failingMachine systemd[1]: Starting Logrotate configuration check...
Mar 05 01:21:06 failingMachine systemd[1]: logrotate-checkconf.service: Main process exited, code=exited, status=1/FAILURE
Mar 05 01:21:06 failingMachine systemd[1]: logrotate-checkconf.service: Failed with result 'exit-code'.
Mar 05 01:21:06 failingMachine systemd[1]: Failed to start Logrotate configuration check.
```

The rest hasn't changed from my message two days ago. There's no hurry, please take your time and test/comment :)
