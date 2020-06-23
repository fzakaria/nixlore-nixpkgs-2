From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH won't work after sleep by inactivity in GNOME sessions
Date: Tue, 23 Jun 2020 13:17:53 +0000
Message-ID: <91351.c648140560@nixpkgs.nixlore.dev>
In-Reply-To: <91351@nixpkgs.nixlore.dev>
References: <91351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91351#issuecomment-648140560
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM auto suspends after 20 minutes and you actually don't have any other way to configure this aside from the way we've home grown into nixos https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/22. 

This is the particular usecase this option conflicts with (mentioned in the issue upstream)

> working over ssh - starting the system either locally or remotely just to connect over ssh means your system will get suspended in 20 minutes regardless of your activity in ssh console. This also applies e.g. when debugging graphical login failures.

I believe the fix there was to be able to configure this in gnome-control-center, which would be to disable auto-suspend in GDM entirely. Do you mean we should have a downstream issue so we don't forget we've grown this functionality ourselves? I'm not entirely sure either if, when it's implemented in g-c-c, it would be compatible with nixos.
