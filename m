From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in the elementary greeter does not work
Date: Sun, 11 Oct 2020 04:18:04 +0000
Message-ID: <100119.c706647487@nixpkgs.nixlore.dev>
In-Reply-To: <100119@nixpkgs.nixlore.dev>
References: <100119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100119#issuecomment-706647487
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `users.users.lightdm.shell = pkgs.bash;`
> 
> Yes, this helped, indeed. I guess, this can be done not in pantheon, but in the lightdm’s own module then, as, I imagine, other GNOME-based DEs/greeters have the same issue.
> 
> The log is still spammed with tens of:
> 
> ```
> Oct 10 23:51:44 kirXps pkexec[18722]: pam_unix(polkit-1:session): session opened for user root by (uid=78)
> Oct 10 23:51:44 kirXps pkexec[18722]: lightdm: Executing command [USER=root] [TTY=unknown] [CWD=/var/lib/lightdm] [COMMAND=/run/current-system/sw/bin/elementary-settings-daemon/gsd-backlight-helper /sys/devices/pci0000:00/0000:00:02.0/drm/card0/card0-eDP-1/intel_backlight 65587]
> ```
> 
> unfortunately, I’m wondering if there could be a way to silence these...

Everytime you press the key to change brightness it turns into a call for gsd-backlight-helper to change brightness. In the latest g-s-d (we use a fork of g-s-d for pantheon so everything still works) this is done with systemd so all that logging would be gone in later versions. I think `pkexec` gets logged default or something.
