From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Mon, 01 Feb 2021 15:00:32 +0000
Message-ID: <111573.c770919833@nixpkgs.nixlore.dev>
In-Reply-To: <111573@nixpkgs.nixlore.dev>
References: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573#issuecomment-770919833
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up is this one:
```
● nextcloud-setup.service
     Loaded: loaded (/nix/store/06j59lm9qkw80c54lfcgzm19hlvv7x2d-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-02-01 14:57:29 UTC; 68ms ago
    Process: 8609 ExecStart=/nix/store/bvvv8kq9qd2irdbq83v4cag4n6bnay3d-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 8609 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 677ms

Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: This can usually be fixed by giving the webserver write access to the apps directory or disabling the appstore in the config file.
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: An unhandled exception has been thrown:
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: Exception: Environment not properly prepared. in /nix/store/mppbmcbqnj6yv8xp27dcbc4a0nxzvbkp-nextcloud-20.0.5/lib/private/Console/Application.php:168
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: Stack trace:
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: #0 /nix/store/mppbmcbqnj6yv8xp27dcbc4a0nxzvbkp-nextcloud-20.0.5/console.php(99): OC\Console\Application->loadCommands(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: #1 /nix/store/mppbmcbqnj6yv8xp27dcbc4a0nxzvbkp-nextcloud-20.0.5/occ(11): require_once('/nix/store/mppb...')
Feb 01 14:57:29 web-prod-f2f8 nextcloud-setup-start[8617]: #2 {main}
Feb 01 14:57:29 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 01 14:57:29 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Feb 01 14:57:29 web-prod-f2f8 systemd[1]: Failed to start nextcloud-setup.service.
```

Work around:
```bash
chmod g+w -R /var/lib/nextcloud/config/ /var/lib/nextcloud/data/ /var/lib/nextcloud/store-apps/
```
