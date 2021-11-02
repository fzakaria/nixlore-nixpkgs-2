From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Tue, 02 Nov 2021 22:03:30 +0000
Message-ID: <143272.c958232850@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-958232850
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haizaar

> > * The clock issue can be workaround by setting `services.xserver.desktopManager.plasma5.runUsingSystemd = true` since [plasma-workspace: fix systemd unit detection and `plasma5.runUsingSystemd` #144098](https://github.com/NixOS/nixpkgs/pull/144098) which is already in `master`.
> 
> This fix didn't work for me. The clock is still broken in exactly the same way as reported in this bug. Even after logging into fresh user. (Again, I'm on Wayland)

Are you sure on nixpkgs `master` and that option is enabled? Please check if the plasma systemd service is started by `systemctl status --user plasma-plasmashell.service`.
- If it's not running, please open another issue for `services.xserver.desktopManager.plasma5.runUsingSystemd` not working. 
- If it's running, then there may be some issue of `systemd`. Since `systemd --user` will load PAM environment, which must contain `TZDIR`, and it will be propagated to other units. In this case please open an issue about "systemd user units not picking PAM environment".
