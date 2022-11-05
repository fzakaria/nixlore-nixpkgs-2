From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 17:19:22 +0000
Message-ID: <122547.c1304594415@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304594415
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why [906a972](https://github.com/NixOS/nixpkgs/commit/906a97280a98669017f0b909e7bd384a30177648) is necessary? The [systemd.unit man](https://www.freedesktop.org/software/systemd/man/systemd.unit.html) says:
> 
> > In cases of unit aliases (described above), dropins for the aliased name and all aliases are loaded.
> 
> So in theory, `dbus-broker.service` (both the system and user units) should just inherit `dbus.service`'s options thanks to the aliases, without having to duplicate them thinking
> 
> Otherwise, if `systemd.services.dbus` and `systemd.user.services.dbus` are effectively hidden when `brokerCfg.enable`, can we move their configs inside `mkIf cfg.enable`?

I think the issue is not with `systemd` itself but rather the nixos activation tooling. Maybe the `switch-to-configuration.pl` script does not handle aliases correctly. I have not looked into that yet..
