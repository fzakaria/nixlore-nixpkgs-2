From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Fri, 12 Jul 2024 16:14:24 +0000
Message-ID: <100205.c2225906907@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-2225906907
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand it should be possible to provide a custom package as part of `config.services.dbus.packages` which then provides e.g. a `<pkg>/share/dbus-1/system.d` directory which would then automatically be included via the XSLT magic, so you should be able to place any configuration files in there that will behave as if written verbatim in the dbus configuration in `/etc/dbus-1`, plus if you really want to overwrite the *entire* configuration you can always `environment.etc."dbus-1".source = lib.mkForce pkgs.linkFarm "my-dbus-config" {}` or something.

Am I wrong here?
I just stumbled across this and thought that either I'm missing something, or this issue is (in a way) obsolete (just with it being a little annoying to configure, but still perfectly possible and extensible without having to maintain two parallel systems).
