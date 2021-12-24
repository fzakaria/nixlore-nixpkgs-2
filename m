From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 20:06:07 +0000
Message-ID: <151974.c1000924495@nixpkgs.nixlore.dev>
In-Reply-To: <151974@nixpkgs.nixlore.dev>
References: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974#issuecomment-1000924495
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where the `~/.config/systemd/user/dbus.service` comes from, most likely it is not Home Manager since HM never has managed the user dbus service, that's done on the system level. You can also tell it's not from HM since it's not pointing into a `home-manager-files` directory.

It should be safe to delete this link and rely on `/etc/systemd/user/dbus.service`/`/etc/systemd/user/dbus.socket` (which I hope you have).
