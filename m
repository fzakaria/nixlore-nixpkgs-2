From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Fri, 27 Aug 2021 09:53:36 +0000
Message-ID: <135544.c907078741@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907078741
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> It should, but I'm not 100% sure either. In case you haven't done it already (or doing it automatically), this is the friendly reminder to make some backups now :)

I've done a backup of my database, thanks!

[...]

> * `pkgs.nextcloud22.overrideAttrs (old: rec { name = "nextcloud-${version}"; version = "22.0.0"; src = { pkgs.fetchurl { url = "..."; sha256 = "..."; }; })`
> 
> As hash, just use the one from [f8b79de](https://github.com/NixOS/nixpkgs/commit/f8b79de69efe236496f4f7ce29517e98255a0078) :)

I've been able to install NC 22.0.0 using this package configuration:
```
    package = pkgs.nextcloud22.overrideAttrs (oldAttrs: rec {
      version = "22.0.0";
      name = "nextcloud-${version}";
      src = pkgs.fetchurl {
        url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
	sha256 = "sha256-ORHTdUw3rKfJtfOys3UTwPK1u5ea8AgWwRF7Hu28XXo=";
      };
    });

```

AFAIU it worked:
```
#$ nixos-container run SWcloud -- nextcloud-occ status
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
  - installed: true
  - version: 22.0.0.11
  - versionstring: 22.0.0
  - edition: 
```

But then:
```
Aug 27 11:44:34 SWcloud systemd[1]: Starting nextcloud-setup.service...
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Nextcloud or one of the apps require upgrade - only a limited number of commands are available
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: You may use your browser or the occ upgrade command to do the upgrade
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Setting log level to debug
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Exception: Updates between multiple major versions and downgrades are unsupported.
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Update failed
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Maintenance mode is kept active
Aug 27 11:44:34 SWcloud nextcloud-setup-start[687]: Resetting log level
Aug 27 11:44:34 SWcloud Nextcloud[687]: {"reqId":"a1gtFNlfNWjkO8yUic3c","level":1,"time":"2021-08-27T09:44:34+00:00","remoteAddr":"","user":"--","app":"updater","method":"","url":"--","message":"\\OC\\Updater::setDebugLogLevel: Set log level to debug","userAgent":"--","version":"22.0.0.11"}
Aug 27 11:44:34 SWcloud Nextcloud[687]: {"reqId":"a1gtFNlfNWjkO8yUic3c","level":0,"time":"2021-08-27T09:44:34+00:00","remoteAddr":"","user":"--","app":"core","method":"","url":"--","message":"starting upgrade from 22.0.0.11 to 22.0.0.11","userAgent":"--","version":"22.0.0.11"}
```
It starts an upgrade `from 22.0.0.11 to 22.0.0.11` and fails.

I really don't know what else I can do.

Thanks! Giovanni.
