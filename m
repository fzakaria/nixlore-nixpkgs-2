From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Sat, 07 Aug 2021 14:31:50 +0000
Message-ID: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upgrading nextcloud 21 to 22 on NixOS 21.05 fails with

> UnexpectedValueException: The files of the app "files" were not correctly replaced before running the update

Updating the files plugin using occ fails:
```
[root@files:~]# nextcloud-occ app:update files
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
```
Full nextcloud-setup.service log
<pre>
Aug 07 16:24:09 files systemd[1]: Starting nextcloud-setup.service...
Aug 07 16:24:09 files sshd[1311]: pam_unix(sshd:auth): authentication failure; logname= uid=0 euid=0 tty=ssh ruser= rhost=58.218.191.211  user=root
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Nextcloud or one of the apps require upgrade - only a limited number of commands are available
Aug 07 16:24:10 files nextcloud-setup-start[1323]: You may use your browser or the occ upgrade command to do the upgrade
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Setting log level to debug
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::setDebugLogLevel: Set log level to debug","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":0,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"core","method":"","url":"--","message":"starting upgrade from 21.0.3.1 to 22.0.0.11","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Deprecated event type for \\OC\\Repair::step: Symfony\\Component\\EventDispatcher\\GenericEvent is used","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Repair::step: Repair step: Repair MySQL collation","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Deprecated event type for \\OC\\Repair::info: Symfony\\Component\\EventDispatcher\\GenericEvent is used","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Repair::info: Repair info: Not a mysql database -> nothing to do","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Deprecated event type for \\OC\\Repair::step: Symfony\\Component\\EventDispatcher\\GenericEvent is used","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Repair::step: Repair step: Repair SQLite autoincrement","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Deprecated event type for \\OC\\Repair::step: Symfony\\Component\\EventDispatcher\\GenericEvent is used","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Repair::step: Repair step: Copy data from accounts table when migrating from ownCloud","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files kernel: refused connection: IN=ens6 OUT= MAC=da:ff:00:00:19:01:98:f2:b3:d9:60:91:08:00 SRC=199.19.226.145 DST=82.195.73.19 LEN=44 TOS=0x00 PREC=0x00 TTL=242 ID=54321 PROTO=TCP SPT=39452 DPT=5555 WINDOW=65535 RES=0x00 SYN URGP=0
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"Deprecated event type for \\OC\\Repair::step: Symfony\\Component\\EventDispatcher\\GenericEvent is used","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Repair::step: Repair step: Drop account terms table when migrating from ownCloud","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Updating database schema
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::dbUpgradeBefore: Updating database schema","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Updated database
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::dbUpgrade: Updated database","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":3,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"{\"Exception\":\"UnexpectedValueException\",\"Message\":\"The files of the app \\\"files\\\" were not correctly replaced before running the update\",\"Code\":0,\"Trace\":[{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/lib/private/Updater.php\",\"line\":261,\"function\":\"checkAppsRequirements\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/lib/private/Updater.php\",\"line\":130,\"function\":\"doUpgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[\"22.0.0.11\",\"21.0.3.1\"]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/core/Command/Upgrade.php\",\"line\":241,\"function\":\"upgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/3rdparty/symfony/console/Command/Command.php\",\"line\":255,\"function\":\"execute\",\"class\":\"OC\\\\Core\\\\Command\\\\Upgrade\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/3rdparty/symfony/console/Application.php\",\"line\":1009,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Command\\\\Command\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/3rdparty/symfony/console/Application.php\",\"line\":273,\"function\":\"doRunCommand\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"OC\\\\Core\\\\Command\\\\Upgrade\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/3rdparty/symfony/console/Application.php\",\"line\":149,\"function\":\"doRun\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/lib/private/Console/Application.php\",\"line\":209,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/console.php\",\"line\":99,\"function\":\"run\",\"class\":\"OC\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/occ\",\"line\":11,\"args\":[\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/console.php\"],\"function\":\"require_once\"}],\"File\":\"/nix/store/9fxgnfrihj0x9hxnfwkkw0r21yh52k5b-nextcloud-22.0.0/lib/private/Updater.php\",\"Line\":378,\"CustomMessage\":\"The files of the app \\\"files\\\" were not correctly replaced before running the update\"}","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":3,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::failure: UnexpectedValueException: The files of the app \"files\" were not correctly replaced before running the update","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files nextcloud-setup-start[1323]: UnexpectedValueException: The files of the app "files" were not correctly replaced before running the update
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Update failed
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Maintenance mode is kept active
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":3,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::updateEnd: Update failed","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files nextcloud-setup-start[1323]: Resetting log level
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::maintenanceActive: Maintenance mode is kept active","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:10 files Nextcloud[1323]: {"reqId":"LQRdgmdXZ7Qnfm0IshAL","level":1,"time":"2021-08-07T14:24:10+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::resetLogLevel: Reset log level to Debug(0)","userAgent":"--","version":"21.0.3.1"}
Aug 07 16:24:11 files systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=5/NOTINSTALLED
Aug 07 16:24:11 files systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 07 16:24:11 files systemd[1]: Failed to start nextcloud-setup.service.
</pre>

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Nextcloud 21 on 21.05
2. Upgrade to Nextcloud 22
3. Boom

### Expected behavior
Upgrade of the file app should happen smoothly? :smile:

### Additional context
```
[root@files:~]# nextcloud-occ app:list
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
Enabled:
  - accessibility: 1.7.0
  - activity: 2.14.3
  - camerarawpreviews: 0.7.11
  - cloud_federation_api: 1.4.0
  - comments: 1.11.0
  - contactsinteraction: 1.2.0
  - dav: 1.17.1
  - documentserver_community: 0.1.11
  - federatedfilesharing: 1.11.0
  - federation: 1.11.0
  - files: 1.16.0
  - files_pdfviewer: 2.1.0
  - files_rightclick: 1.0.0
  - files_sharing: 1.13.1
  - files_trashbin: 1.11.0
  - files_versions: 1.14.0
  - files_videoplayer: 1.10.0
  - firstrunwizard: 2.10.0
  - groupfolders: 9.0.2
  - logreader: 2.6.0
  - lookup_server_connector: 1.9.0
  - maps: 0.1.9
  - metadata: 0.14.0
  - nextcloud_announcements: 1.10.0
  - notifications: 2.9.0
  - oauth2: 1.9.0
  - onlyoffice: 7.0.2
  - password_policy: 1.11.0
  - photos: 1.3.0
  - privacy: 1.5.0
  - provisioning_api: 1.11.0
  - recommendations: 1.0.0
  - serverinfo: 1.11.0
  - settings: 1.3.0
  - sharebymail: 1.11.0
  - support: 1.4.0
  - survey_client: 1.9.0
  - systemtags: 1.11.0
  - text: 3.2.0
  - theming: 1.12.0
  - twofactor_backupcodes: 1.10.0
  - twofactor_u2f: 6.2.0
  - updatenotification: 1.11.0
  - user_ldap: 1.11.0
  - user_status: 1.1.1
  - viewer: 1.5.0
  - weather_status: 1.1.0
  - workflowengine: 2.3.0
Disabled:
  - admin_audit
  - circles
  - dashboard
  - encryption
  - files_external
  - gpxedit
```
### Notify maintainers

@Ma27 @bbenno

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nextcloud
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133021
