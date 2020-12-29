From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Tue, 29 Dec 2020 20:58:22 +0000
Message-ID: <93199.c752238923@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-752238923
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating further. It seems that if I `systemctl --user import-environment` and restart dbus afterwards it works correctly.

AFAIU the challenge is to get xdg-desktop-portal and co. to have access to env vars defined by sway.
Adding `systemctl --user import-environment` does not work because at that time dbus is already started when sway starts.
My workflow is 
1. login to tty and get a zsh login shell
2. type `sway` in that shell.
logind starts dbus on login. Too early for me.

Another option seems to use `dbus-update-activation-environment --systemd --all`. This should work for the portals that have not yet been activated. But if your sway config starts applications (mine starts firefox and waybar) then it gets racy. Will report here my attempts.

@calbrecht Could you explain how you are running sway ? I cannot believe it only fails for me.
