From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Sun, 10 Jan 2021 14:47:04 +0000
Message-ID: <108672.c757488435@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-757488435
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add this, `systemctl status gdm.service` outputs `gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation`. @benneti If your Gnome-session does not show up, run that command to see if you get the same error message.

Also, it seems like the bug is not 100% deterministic: when rebooting often enough, it will work sometimes. So I suppose that there is some race hazard between two services owning that dbus name. Maybe I'll try looking at the session to find out which service took the name.
