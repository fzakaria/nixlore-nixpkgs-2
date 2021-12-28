From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Tue, 28 Dec 2021 22:53:43 +0000
Message-ID: <128464.c1002312157@nixpkgs.nixlore.dev>
In-Reply-To: <128464@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#issuecomment-1002312157
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok :) I'm just wondering, whether a module really is necessary. Naive me would think that it is sufficient to put the package into `services.dbus.packages` - since this service is only DBUS activated?

Edit:

Most likely, the following is required to use `realmd`:

```nix
{
  services.dbus.packages = [ realmd ];                                                                                
  systemd.packages = [ realmd ];                                                                                      
  environment.systemPackages = [ realmd ];
}
```

However, this fails on launching the `realmd.service` with the following error:

```
systemd[1]: Starting Realm and Domain Configuration...
realmd[224560]: couldn't load distro configuration file: /nix/store/idzzb0lmi9czm4q3l4jbzmam75m9qlk5-realmd-0.17.0/lib/realmd/realmd-distro.conf: No such file or directory
realmd[224560]: couldn't load distro configuration file: /nix/store/idzzb0lmi9czm4q3l4jbzmam75m9qlk5-realmd-0.17.0/lib/realmd/realmd-distro.conf: No such file or directory
systemd[1]: realmd.service: Main process exited, code=dumped, status=5/TRAP
systemd[1]: realmd.service: Failed with result 'core-dump'.
systemd[1]: Failed to start Realm and Domain Configuration.
```

Upon closer inspection, I believe it would be better not to remove the `realmd-distro.conf`, but rather to just `touch` it. All relevant settings are then set via `environment.etc."realmd.conf".text = '' ... ''`? From the manual:

> Only specify the settings you wish to override in the /etc/realmd.conf file. Settings not specified will be loaded from their packaged defaults which can be found in /usr/lib/realmd/realmd-defaults.conf and /usr/lib/realmd/realmd-distro.conf.

Tricky is that we have neither `adcli` nor `ipa-client` packaged. 

~~If we would modify [the configure script](https://gitlab.freedesktop.org/realmd/realmd/-/blob/master/configure.ac#L430) to set `privatedir` to add this to `configureFlags` `--with-privatedir=/etc/realmd` for example, we could avoid all the override stuff and just have no `whatever.conf` in the package itself.~~ This is not viable, the install script would try to copy stuff to `/etc`
