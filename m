From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Tue, 24 Aug 2021 10:51:11 +0000
Message-ID: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When upgrading NixOS via `nixos-rebuild switch --upgrade` I got this error on one of my containers with nextcloud22 installad: `Updates between multiple major versions and downgrades are unsupported`

I had previously upgraded from nextcloud21 to nextcloud22 and this upgrade is not a major version upgrade (nor a downgrade).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch --upgrade`

### Expected behavior
Nextcloud upgrade

### Additional context

I've also opened a similar bug report upstream: https://github.com/nextcloud/server/issues/28581

I'm using nextcloud since nextcloud18 package version and always upgraded (sometimes with issues connected to app failing to upgrade and interfering with the core upgrade) with the `nextcloud-occ upgrade` command.

I've other containers with the very same setting of this one and the upgrade in all other containers have worked with no issue: **could it be an issue connected with the status of the config/filesystem?**.  I've compared the result of `nixos-container run SWcloud -- nextcloud-occ config:list system` with that of other containers but they are equivalent.

This is the output of the upgrade command:

```
/sudo:root@softwareworkers.node001:/etc/ #$ nixos-container run SWcloud -- nextcloud-occ upgrade
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
Setting log level to debug
Exception: Updates between multiple major versions and downgrades are unsupported.
Update failed
Maintenance mode is kept active
Resetting log level
```

This is the log (via `nixos-container run SWcloud -- journalctl -f` in during the upgrade):

```
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":1,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::setDebugLogLevel: Set log level to debug","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":0,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"core","method":"","url":"--","message":"starting upgrade from 22.0.0.11 to 22.1.0.1","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":3,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"{\"Exception\":\"Exception\",\"Message\":\"Updates between multiple major versions and downgrades are unsupported.\",\"Code\":0,\"Trace\":[{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Updater.php\",\"line\":130,\"function\":\"doUpgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[\"22.1.0.1\",\"22.0.0.11\"]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/core/Command/Upgrade.php\",\"line\":241,\"function\":\"upgrade\",\"class\":\"OC\\\\Updater\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Command/Command.php\",\"line\":255,\"function\":\"execute\",\"class\":\"OC\\\\Core\\\\Command\\\\Upgrade\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":1009,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Command\\\\Command\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":273,\"function\":\"doRunCommand\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"OC\\\\Core\\\\Command\\\\Upgrade\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/3rdparty/symfony/console/Application.php\",\"line\":149,\"function\":\"doRun\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Console/Application.php\",\"line\":209,\"function\":\"run\",\"class\":\"Symfony\\\\Component\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Input\\\\ArgvInput\"},{\"__class__\":\"Symfony\\\\Component\\\\Console\\\\Output\\\\ConsoleOutput\"}]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/console.php\",\"line\":99,\"function\":\"run\",\"class\":\"OC\\\\Console\\\\Application\",\"type\":\"->\",\"args\":[]},{\"file\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/occ\",\"line\":11,\"args\":[\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/console.php\"],\"function\":\"require_once\"}],\"File\":\"/nix/store/6bqjr2cs4nidr26ld1hka3sky1dnlh4g-nextcloud-22.1.0/lib/private/Updater.php\",\"Line\":231,\"CustomMessage\":\"Updates between multiple major versions and downgrades are unsupported.\"}","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":3,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::failure: Exception: Updates between multiple major versions and downgrades are unsupported.","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":3,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::updateEnd: Update failed","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":1,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::maintenanceActive: Maintenance mode is kept active","userAgent":"--","version":"22.0.0.11"}
Aug 24 11:43:15 SWcloud Nextcloud[1057]: {"reqId":"1pbB84KSUjoX9lBEBKPJ","level":1,"time":"2021-08-24T09:43:15+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::resetLogLevel: Reset log level to Debug(0)","userAgent":"--","version":"22.0.0.11"}

```


### Notify maintainers

@schneefux @bachp @globin @fpletz @Ma27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.113, NixOS, 21.05.2549.a1007637cea (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2549.a1007637cea"`
 - channels(gbiscuolo): `"nixos-19.03.172764.50d5d73e22b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



```

Any hint how to solve this issue please?

Thanks! Giovanni.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135544
