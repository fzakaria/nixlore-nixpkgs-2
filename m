From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Fri, 27 Aug 2021 13:56:40 +0000
Message-ID: <135544.c907222567@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907222567
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I've managed to start the fresh instance with NC 22.0.0 installed; I made it as described below:

> 1. I made a copy of the original database (pgsql) via `CREATE DATABASE cloudswcloud2 WITH TEMPLATE cloudswcloud OWNER cloudswcloud;`

> 2. I added a new container with this configuration:
>
> ```
> containers.SW2cloud = {
>  autoStart = true;
>  privateNetwork = true;
>  hostAddress = "192.168.200.10";
>  localAddress = "192.168.200.99";
>  config = { config, pkgs, ... }: {
> 
>   system = {
>    stateVersion = "20.05";
>   };
> 
> [OMISSIS]
> 
>   # WARNING: used **only** for first installation
>   # further config (means parameters in config section) must be done via web UI
>   # see https://nixos.org/nixos/manual/index.html#module-services-nextcloud-pitfalls-during-upgrade
>   services.nextcloud = {
>     enable = true;
>     logLevel = 0;
>     package = pkgs.nextcloud22.overrideAttrs (oldAttrs: rec {
>       version = "22.0.0";
>       name = "nextcloud-${version}";
>       src = pkgs.fetchurl {
>         url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
> 	sha256 = "sha256-ORHTdUw3rKfJtfOys3UTwPK1u5ea8AgWwRF7Hu28XXo=";
>       };
>     });
>     webfinger = true;
>     autoUpdateApps.enable = false;
>     hostName = "xtcloud.softwareworkers.it";
>     https = true;
>     maxUploadSize = "512M";
>     config = {
>       overwriteProtocol = "https";
>       dbtype = "pgsql";
>       dbhost = "pgsql001.local";
>       dbuser = "cloudswcloud";
>       dbname = "cloudswcloud2";
>       dbpassFile = "/etc/nixos/secrets/xtcloud_dbpass";
>       adminuser = "admin";
>       adminpassFile = "/etc/nixos/secrets/xtcloud_adminpass";
>     };
>   };

in the configuration above I forgot to add `dbtableprefix = "xtcloud_";`; I've fixed that meanwhile

[...]

> I think the problem is that `/var/lib/containers/SW2cloud/var/lib/nextcloud/config/config.php` is empty.

I "manually" copied the `config.php` in the `SWcloud` (the other instance) directory `/var/lib/nextcloud/config/` to the `SW2cloud` one and edited it fixing some different variable values.

This is the `SW2cloud` `config.php`:

```
<?php
$CONFIG = array (
  'apps_paths' =>
  array (
    0 =>
    array (
      'path' => '/var/lib/nextcloud/apps',
      'url' => '/apps',
      'writable' => false,
    ),
    1 =>
    array (
      'path' => '/var/lib/nextcloud/store-apps',
      'url' => '/store-apps',
      'writable' => true,
    ),
  ),
  'datadirectory' => '/var/lib/nextcloud/data',
  'skeletondirectory' => '',
  'memcache.local' => '\\OC\\Memcache\\APCu',
  'log_type' => 'syslog',
  'passwordsalt' => 'i5D6N4HdsIowuuScIIBUJv+K1fGOeM',
  'secret' => '**OMISSIS**',
  'dbtype' => 'pgsql',
  'version' => '22.0.0.11',
  'overwrite.cli.url' => 'http://localhost',
  'dbname' => 'cloudswcloud2',
  'dbhost' => 'pgsql001.local',
  'dbport' => '',
  'dbtableprefix' => 'xtcloud_',
  'dbuser' => 'cloudswcloud',
  'installed' => true,
  'instanceid' => 'oczwnjf4z7si',
  'overwriteprotocol' => 'https',
  'trusted_proxies' =>
  array (
  ),
  'log_level' => '2',
  'loglevel' => 0,
  'maintenance' => true,
  'mail_smtpmode' => 'smtp',
  'mail_smtpsecure' => 'tls',
  'mail_sendmailmode' => 'smtp',
  'mail_from_address' => 'do.not.reply',
  'mail_domain' => 'softwareworkers.it',
  'mail_smtpauth' => 1,
  'mail_smtpauthtype' => 'LOGIN',
  'mail_smtphost' => 'submission.meup.it',
  'mail_smtpport' => '587',
  'mail_smtpname' => 'do.not.reply@softwareworkers.it',
  'mail_smtppassword' => '**OMISSIS**',
  'theme' => '',
  'data-fingerprint' => 'f2b6b735584b1b55eabf3ce0c0f225f5',
  'trusted_domains' =>
  array (
    0 => 'xtcloud.softwareworkers.it',
  ),
  'dbpassword' => '**OMISSIS**',
);
```


Now the NC is installed in the new instance:

```
#$ nixos-container run SW2cloud -- nextcloud-occ status
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
  - installed: true
  - version: 22.0.0.11
  - versionstring: 22.0.0
  - edition:
```

But If I try to start NC with `nixos-container run SW2cloud -- systemctl restart nextcloud-setup` I get the very same error I get with my other instance:

```
Aug 27 15:40:48 SW2cloud systemd[1]: Starting nextcloud-setup.service...
Aug 27 15:40:48 SW2cloud nextcloud-setup-start[452]: Nextcloud or one of the apps require upgrade - only a limited number of commands are available
Aug 27 15:40:48 SW2cloud nextcloud-setup-start[452]: You may use your browser or the occ upgrade command to do the upgrade
Aug 27 15:40:48 SW2cloud nextcloud-setup-start[452]: Setting log level to debug
Aug 27 15:40:48 SW2cloud Nextcloud[452]: {"reqId":"UoVDJPcquIm1ifpOgkvR","level":1,"time":"2021-08-27T13:40:48+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::setDebugLogLevel: Set log level to debug","userAgent":"--","version":"22.0.0.11"}
Aug 27 15:40:48 SW2cloud Nextcloud[452]: {"reqId":"UoVDJPcquIm1ifpOgkvR","level":0,"time":"2021-08-27T13:40:48+00:00","remoteAddr":"","user":"--","app":"core","method":"","url":"--","message":"starting upgrade from 22.0.0.11 to 22.0.0.11","userAgent":"--","version":"22.0.0.11"}
Aug 27 15:40:48 SW2cloud Nextcloud[452]: {"reqId":"UoVDJPcquIm1ifpOgkvR","level":3,"time":"2021-08-27T13:40:48+00:00","remoteAddr":"","user":"--","app":"no app in context","method":"","url":"--","message":"{\"Exception\":\"Exception\",\"Message\":\"Updates between multiple major versions and downgrades are unsupported.\" [...]
```

It seems the problem is reproducible and since it occurs in a new instance (although configured almost the same) I guess is some state in the database that does not match the state of the filesystem/config: what do you think?

Thanks! Giovanni.
