From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Wed, 25 Aug 2021 13:19:45 +0000
Message-ID: <135544.c905495183@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-905495183
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Maximilian @Ma27 and all other maintainers,

> > I must add that I tried stopping/starting the container with the problematic instance of nextcloud via systemctl [stop|start] [container@SWcloud.service](mailto:container@SWcloud.service) and I got an error related to the database connection (no route to host):
> 
> That's a bug in the nixos-container implementation,

Please is there a bug report opened so I can follow it?

> the networking uplink doesn't work until it's fully booted (i.e. `multi-user.target` is reached, because _after that_ the host-side veth interface will be configured).

Please is there any workaround?

> > If I try to restart the nextcloud-setup afterwards, I get the error reported in my first report (Exception: Updates between multiple major versions and downgrades are unsupported.): is it possible that the second error is connected to the route not found error?
> 
> Yes, perhaps some inconsistent state was somehow reached.

This is the same suspect I have /but/ I'm not able to find the inconsistent state value :-(
 
> After skimming through the updater code: which `version` is in your `/var/lib/nextcloud/config/config.php`? Because that one has to be "compatible" with the hard-coded version from the source AFAIU.

Well, actually the config is in `/var/lib/nextcloud/xtcloud.softwareworkers.it/config/config.php`:

```
  'version' => '22.0.0.11',
```

For completeness, this is what I get from the `occ config:list system` command:

```
/sudo:root@softwareworkers.node001:/etc/ #$ nixos-container run SWcloud -- nextcloud-occ config:list system
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
{
    "system": {
        "apps_paths": [
            {
                "path": "\/var\/lib\/nextcloud\/xtcloud.softwareworkers.it\/apps",
                "url": "\/apps",
                "writable": false
            },
            {
                "path": "\/var\/lib\/nextcloud\/xtcloud.softwareworkers.it\/store-apps",
                "url": "\/store-apps",
                "writable": true
            }
        ],
        "datadirectory": "***REMOVED SENSITIVE VALUE***",
        "skeletondirectory": "",
        "memcache.local": "\\OC\\Memcache\\APCu",
        "log_type": "syslog",
        "passwordsalt": "***REMOVED SENSITIVE VALUE***",
        "secret": "***REMOVED SENSITIVE VALUE***",
        "dbtype": "pgsql",
        "version": "22.0.0.11",
        "overwrite.cli.url": "http:\/\/localhost",
        "dbname": "***REMOVED SENSITIVE VALUE***",
        "dbhost": "***REMOVED SENSITIVE VALUE***",
        "dbport": "",
        "dbtableprefix": "xtcloud_",
        "dbuser": "***REMOVED SENSITIVE VALUE***",
        "installed": true,
        "instanceid": "***REMOVED SENSITIVE VALUE***",
        "overwriteprotocol": "https",
        "trusted_proxies": "***REMOVED SENSITIVE VALUE***",
        "log_level": "0",
        "loglevel": 0,
        "maintenance": true,
        "mail_smtpmode": "smtp",
        "mail_smtpsecure": "tls",
        "mail_sendmailmode": "smtp",
        "mail_from_address": "***REMOVED SENSITIVE VALUE***",
        "mail_domain": "***REMOVED SENSITIVE VALUE***",
        "mail_smtpauth": 1,
        "mail_smtpauthtype": "LOGIN",
        "mail_smtphost": "***REMOVED SENSITIVE VALUE***",
        "mail_smtpport": "587",
        "mail_smtpname": "***REMOVED SENSITIVE VALUE***",
        "mail_smtppassword": "***REMOVED SENSITIVE VALUE***",
        "theme": "",
        "data-fingerprint": "f2b6b735584b1b55eabf3ce0c0f225f5",
        "trusted_domains": [
            "xtcloud.softwareworkers.it"
        ],
        "dbpassword": "***REMOVED SENSITIVE VALUE***"
    }
}

```

I already checked the config and AFAIU there is nothing "suspect" in it.

I'm lost :-(

Thanks! Giovanni.
