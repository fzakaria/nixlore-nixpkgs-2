From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Mon, 01 Feb 2021 14:51:12 +0000
Message-ID: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `nextcloud-setup` service is run as user `nextcloud`, but the script executed by it attempts to `chgrp` on directories it potentially lacks the privilege to do so.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.nextcloud.enable = true;`
2. Have one of `/var/lib/nextcloud/config`, `/var/lib/nextcloud/data`, `/var/lib/nextcloud/store-apps` owned by a user/group which doesn't permit the user `nextcloud` to execute `chgrp` on them (e.g. `root:root`).
3. `nixos-rebuild switch`

**Expected behavior**
Nextcloud is started

**Screenshots**
```
● nextcloud-setup.service
     Loaded: loaded (/nix/store/06j59lm9qkw80c54lfcgzm19hlvv7x2d-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-02-01 14:30:03 UTC; 660ms ago
    Process: 7558 ExecStart=/nix/store/bvvv8kq9qd2irdbq83v4cag4n6bnay3d-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 7558 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out                                                                                                                                                        
        CPU: 15ms
                                                                                                                                                                                  
Feb 01 14:30:03 web-prod-f2f8 systemd[1]: Starting nextcloud-setup.service...
Feb 01 14:30:03 web-prod-f2f8 nextcloud-setup-start[7563]: chgrp: changing group of '/var/lib/nextcloud/config/override.config.php': Operation not permitted
Feb 01 14:30:03 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Feb 01 14:30:03 web-prod-f2f8 nextcloud-setup-start[7563]: chgrp: changing group of '/var/lib/nextcloud/config': Operation not permitted
Feb 01 14:30:03 web-prod-f2f8 systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Feb 01 14:30:03 web-prod-f2f8 systemd[1]: Failed to start nextcloud-setup.service.                                                                                                
warning: error(s) occurred while switching to the new configuration
```

**Additional context**
The `nextcloud-setup` service should be split into 2 separate ones:
- `nextcloud-setup-permissions` - executed as `root`, giving it all privileges needed to adjust any possible constellation of permissions.
- `nextcloud-setup-application` - executed as `nextcloud`, for handling all application related things executed with restricted privileges.

**Notify maintainers**
@Ma27 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 20.09.2788.b3c5433d31d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09.2788.b3c5433d31d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.nextcloud
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111573
