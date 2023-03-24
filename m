From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 17:03:10 +0000
Message-ID: <222904.c1483130405@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483130405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats the problem - `~/.config/user-dirs.dirs` is not created, with override its also not created.

That means `xdg-user-dirs-update` was not run, possibly due to component responsible for running autostart entries being broken.

> I think the reason why Plasma behaves like that is that not everyone wants those in home directory and lone "Desktop" folder suffices for Plasma, so the switch what to create might be of use.

That would mean they explicitly blacklisted `xdg-user-dirs.desktop` from autostart. That does not sound likely. Especially when there is not really any downside from running it.

> On systems with users with different preferances, once could limit it to Desktop-only, so those users who wish it, should then add `xdg-user-dirs-update` manually to DE autostart.

Installing `xdg-user-dirs` already adds it to autostart.
