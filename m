From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Mon, 01 Feb 2021 14:56:32 +0000
Message-ID: <111573.c770917040@nixpkgs.nixlore.dev>
In-Reply-To: <111573@nixpkgs.nixlore.dev>
References: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573#issuecomment-770917040
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To work around this for my local setup, I manually executed the 1st part of the script as `root`:
```bash
chmod og+x /var/lib/nextcloud                                                            
ln -sf /nix/store/mppbmcbqnj6yv8xp27dcbc4a0nxzvbkp-nextcloud-20.0.5/apps /var/lib/nextcloud/
                                                                                                                                                                                  
# create nextcloud directories.                                                          
# if the directories exist already with wrong permissions, we fix that
for dir in /var/lib/nextcloud/config /var/lib/nextcloud/data /var/lib/nextcloud/store-apps; do
  if [ ! -e $dir ]; then
    install -o nextcloud -g nextcloud -d $dir
  elif [ $(stat -c "%G" $dir) != "nextcloud" ]; then
    chgrp -R nextcloud $dir
  fi
done

ln -sf /nix/store/r4hmddjc5fcj516zjx97z72nk7mgx2mw-nextcloud-config.php /var/lib/nextcloud/config/override.config.php
```

Ending up with this now:
```
● nextcloud-setup.service
     Loaded: loaded (/nix/store/06j59lm9qkw80c54lfcgzm19hlvv7x2d-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-02-01 14:53:25 UTC; 74ms ago
    Process: 8358 ExecStart=/nix/store/bvvv8kq9qd2irdbq83v4cag4n6bnay3d-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 8358 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 22ms

Feb 01 14:53:25 web-prod-f2f8 systemd[1]: Starting nextcloud-setup.service...
Feb 01 14:53:25 web-prod-f2f8 nextcloud-setup-start[8364]: ln: failed to create symbolic link '/var/lib/nextcloud/config/override.config.php': Permission denied
Feb 01 14:53:25 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 01 14:53:25 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Feb 01 14:53:25 web-prod-f2f8 systemd[1]: Failed to start nextcloud-setup.service.
```

Permissions:
```
# ls -ld /var/lib/nextcloud/config
drwxr-xr-x 2 root nextcloud 4096 Feb  1 14:53 /var/lib/nextcloud/config
```

So this (`chmod g+w /var/lib/nextcloud/config`) needs to be taken into account as well.
