From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 17:59:09 +0000
Message-ID: <122547.c1304601346@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304601346
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So in theory, `dbus-broker.service` (both the system and user units) should just inherit `dbus.service`'s options thanks to the aliases, without having to duplicate them thinking
> 
> Otherwise, if `systemd.services.dbus` and `systemd.user.services.dbus` are effectively hidden when `brokerCfg.enable`, can we move their configs inside `mkIf cfg.enable`?

we could move the `reloadIfChanged` stuff inside `mkIf cfg.enable` I guess..
