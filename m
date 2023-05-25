From: "pjjonas" <pjjonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sssd.service doesn't start anymore
Date: Thu, 25 May 2023 08:36:34 +0000
Message-ID: <233948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233948
X-GitHub-Login: pjjonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After recent update the sssd.service doesn't start anymore.

Mai 25 10:21:56 s904 sssd_be[24405]: Starting with debug level = 0x0070
Mai 25 10:21:56 s904 sssd_be[24405]: Starting up
Mai 25 10:21:56 s904 sssd_be[24405]: 'files' provider is configured for 'id', but support wasn't built
Mai 25 10:21:56 s904 sssd_be[24405]: Unsupported provider 'files' is used in SSSD config.
Mai 25 10:21:56 s904 sssd_be[24405]: Unable to load DP configuration [1432158263]: Invalid SSSD configuration detected
Mai 25 10:21:56 s904 sssd_be[24405]: Unable to initialize DP targets [1432158263]: Invalid SSSD configuration detected
Mai 25 10:21:56 s904 sssd[24096]: Child [24405] ('FRITZ.BOX':'%BE_FRITZ.BOX') exited with code [3]
Mai 25 10:21:59 s904 sssd[24096]: Providers did not start in time, forcing services startup!
Mai 25 10:21:59 s904 sssd_nss[24406]: Starting with debug level = 0x0070
Mai 25 10:21:59 s904 sssd_nss[24406]: Starting up
Mai 25 10:21:59 s904 sssd_nss[24406]: check_file failed for [/var/lib/sss/pipes/private/sbus-dp_FRITZ.BOX].
Mai 25 10:21:59 s904 sssd_nss[24406]: Failed to connect to backend server.
Mai 25 10:21:59 s904 sssd_nss[24406]: fatal error setting up backend connector
Mai 25 10:21:59 s904 sssd_nss[24406]: sss_process_init() failed
Mai 25 10:21:59 s904 sssd[24096]: Child [24406] ('nss':'nss') exited with code [3]
Mai 25 10:21:59 s904 sssd_pam[24407]: Starting with debug level = 0x0070
Mai 25 10:21:59 s904 sssd_pam[24407]: Starting up
Mai 25 10:21:59 s904 sssd_pam[24407]: check_file failed for [/var/lib/sss/pipes/private/sbus-dp_FRITZ.BOX].
Mai 25 10:21:59 s904 sssd_pam[24407]: Failed to connect to backend server.
Mai 25 10:21:59 s904 sssd_pam[24407]: fatal error setting up backend connector
Mai 25 10:21:59 s904 sssd_pam[24407]: sss_process_init() failed
Mai 25 10:21:59 s904 sssd[24096]: Child [24407] ('pam':'pam') exited with code [3]
Mai 25 10:21:59 s904 sssd_nss[24408]: Starting with debug level = 0x0070
Mai 25 10:21:59 s904 sssd_nss[24408]: Starting up
Mai 25 10:21:59 s904 sssd_nss[24408]: check_file failed for [/var/lib/sss/pipes/private/sbus-dp_FRITZ.BOX].
Mai 25 10:21:59 s904 sssd_nss[24408]: Failed to connect to backend server.
Mai 25 10:21:59 s904 sssd_nss[24408]: fatal error setting up backend connector
Mai 25 10:21:59 s904 sssd_nss[24408]: sss_process_init() failed
Mai 25 10:21:59 s904 sssd[24096]: Child [24408] ('nss':'nss') exited with code [3]
Mai 25 10:21:59 s904 sssd_pam[24409]: Starting with debug level = 0x0070
Mai 25 10:21:59 s904 sssd_pam[24409]: Starting up
Mai 25 10:21:59 s904 sssd_pam[24409]: check_file failed for [/var/lib/sss/pipes/private/sbus-dp_FRITZ.BOX].
Mai 25 10:21:59 s904 sssd_pam[24409]: Failed to connect to backend server.
Mai 25 10:21:59 s904 sssd_pam[24409]: fatal error setting up backend connector
Mai 25 10:21:59 s904 sssd_pam[24409]: sss_process_init() failed
Mai 25 10:21:59 s904 sssd[24096]: Child [24409] ('pam':'pam') exited with code [3]
Mai 25 10:22:00 s904 sssd_be[24410]: Starting with debug level = 0x0070
Mai 25 10:22:00 s904 sssd_be[24410]: Starting up
Mai 25 10:22:00 s904 sssd_be[24410]: 'files' provider is configured for 'id', but support wasn't built
Mai 25 10:22:00 s904 sssd_be[24410]: Unsupported provider 'files' is used in SSSD config.
Mai 25 10:22:00 s904 sssd_be[24410]: Unable to load DP configuration [1432158263]: Invalid SSSD configuration detected
Mai 25 10:22:00 s904 sssd_be[24410]: Unable to initialize DP targets [1432158263]: Invalid SSSD configuration detected
Mai 25 10:22:00 s904 sssd[24096]: Child [24410] ('FRITZ.BOX':'%BE_FRITZ.BOX') exited with code [3]
Mai 25 10:22:00 s904 sssd[24096]: Process [FRITZ.BOX], definitely stopped!
Mai 25 10:22:00 s904 sssd[24096]: Exiting the SSSD. Could not restart critical service [FRITZ.BOX].
Mai 25 10:22:00 s904 sssd[24096]: Returned with: 1
Mai 25 10:22:00 s904 sssd[24096]: Terminating [pam][24409]
Mai 25 10:22:00 s904 sssd[24096]: Terminating [nss][24408]
Mai 25 10:22:00 s904 sssd[24096]: Error removing pidfile! (2 [No such file or directory])
Mai 25 10:22:00 s904 systemd[1]: sssd.service: Control process exited, code=exited, status=1/FAILURE



### Steps to reproduce

Update system

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3, NixOS, 23.11 (Tapir), 23.11.20230524.f91ee30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(...): `""`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(...): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233948
