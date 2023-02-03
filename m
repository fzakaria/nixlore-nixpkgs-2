From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Fri, 03 Feb 2023 03:57:41 +0000
Message-ID: <111573.c1414847688@nixpkgs.nixlore.dev>
In-Reply-To: <111573@nixpkgs.nixlore.dev>
References: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573#issuecomment-1414847688
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same problem.
```
× nextcloud-setup.service
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Fri 2023-02-03 04:55:05 CET; 5s ago
    Process: 63674 ExecStart=/nix/store/xwaiyrikig527y3p8avwr0lpv79cs9xp-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 63674 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 8ms

Feb 03 04:55:05 Flandre systemd[1]: Starting nextcloud-setup.service...
Feb 03 04:55:05 Flandre nextcloud-setup-start[63679]: chgrp: changing group of '/var/lib/nextcloud/config/override.config.php': Operation not permitted
Feb 03 04:55:05 Flandre nextcloud-setup-start[63679]: chgrp: changing group of '/var/lib/nextcloud/config/config.php': Operation not permitted
Feb 03 04:55:05 Flandre nextcloud-setup-start[63679]: chgrp: changing group of '/var/lib/nextcloud/config': Operation not permitted
Feb 03 04:55:05 Flandre systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 03 04:55:05 Flandre systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Feb 03 04:55:05 Flandre systemd[1]: Failed to start nextcloud-setup.service.
warning: error(s) occurred while switching to the new configuration
```
Pretty sure the nix package manager screws up here, becomes the folders belong to a non-existant user:
```
lrwxrwxrwx 65 nextcloud  3 Feb 04:55 apps -> /nix/store/vdx4dkgfmqv8la4l9m9nhafm4fxincps-nextcloud-25.0.3/apps
drwxr-xr-x  - 995       13 Jan 05:08 config
drwxrwx---  - 995       13 Jan 05:18 data
lrwxrwxrwx 52 nextcloud  3 Feb 04:55 nix-apps -> /nix/store/vciqg3amwsga5dgzx6ynwci8wkkyhda4-nix-apps
drwxr-xr-x  - 995       13 Jan 03:53 store-apps
```
setting those folders to both user and group `nextcloud:nextcloud` solves the launching issue. But it's not enough, because the config file is still blocked:
![image](https://user-images.githubusercontent.com/60887273/216510165-1d5a44ed-8a65-49bd-b42e-1602b2eeb9e8.png)

Guess it's due to this.
```
.rw-r----- 911 995       993       13 Jan 05:08 config.php
```

Turned Nextcloud to `enable = false`, rebooted, deleted `/var/lib/nextcloud`, renabled and now everything just works. Strange.
