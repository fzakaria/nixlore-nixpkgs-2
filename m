From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: remove exit code 2 from exit status success
Date: Sat, 22 Oct 2022 19:34:09 +0000
Message-ID: <190772.c1287892347@nixpkgs.nixlore.dev>
In-Reply-To: <190772@nixpkgs.nixlore.dev>
References: <190772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190772#issuecomment-1287892347
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this on NixOS 22.05 again, so adding the backport release-22.05 label:
```
$ systemctl status syncthing
○ syncthing.service - Syncthing service
     Loaded: loaded (/etc/systemd/system/syncthing.service; enabled; vendor preset: enabled)
     Active: inactive (dead) since Sat 2022-10-22 19:16:08 CEST; 2h 12min ago
    Process: 1528 ExecStart=/nix/store/7x0m9g1kqa6gn4vg9lmizr2lysdkhqz8-syncthing-1.20.4/bin/syncthing -no-browser -gui-address=0.0.0.0:8384 -home=/var/lib/syncthing (code=exited, status=2)
   Main PID: 1528 (code=exited, status=2)
         IP: 1.6M in, 924.1K out
        CPU: 11.024s

Oct 22 19:13:02 mini syncthing[1528]: [NBWRH] 2022/10/22 19:13:02 INFO: Error on folder "<REDACTED>" (<REDACTED>) changed: "insufficient space on disk for database (/var/lib/syncthing/index-v0.14.0.db): current 0.00 % < required 0.1 %" -> "insufficient space on disk >
Oct 22 19:16:07 mini syncthing[1528]: [NBWRH] 2022/10/22 19:16:07 WARNING: Fatal error: <REDACTED> Update(<REDACTED>, [4]): write /var/lib/syncthing/index-v0.14.0.db/010522.log: no space left on device
Oct 22 19:16:07 mini syncthing[1528]: panic: write x: no space left on device
Oct 22 19:16:07 mini syncthing[1528]: [monitor] 2022/10/22 19:16:07 WARNING: Panic detected, writing to "/var/lib/syncthing/panic-20221022-191607.log"
Oct 22 19:16:07 mini syncthing[1528]: [monitor] 2022/10/22 19:16:07 WARNING: Please check for existing issues with similar panic message at https://github.com/syncthing/syncthing/issues/
Oct 22 19:16:07 mini syncthing[1528]: [monitor] 2022/10/22 19:16:07 WARNING: If no issue with similar panic message exists, please create a new issue with the panic log attached
Oct 22 19:16:07 mini syncthing[1528]: [monitor] 2022/10/22 19:16:07 INFO: Reporting crash found in panic-20221022-191607.log (report ID 74335752) ...
Oct 22 19:16:08 mini systemd[1]: syncthing.service: Deactivated successfully.
Oct 22 19:16:08 mini systemd[1]: syncthing.service: Consumed 11.024s CPU time, received 1.6M IP traffic, sent 924.1K IP traffic.
```
(The service runs out of space, exits with code 2, but systemd marks the service as succeeded.)
