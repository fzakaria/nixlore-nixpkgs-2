From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Sat, 15 May 2021 03:00:51 +0000
Message-ID: <102542.c841589212@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-841589212
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we also need to create a common session wrapper for all display managers and then specialize Wayland & X session wrappers on top of it.

Currently, if you use SDDM + Sway, there's no session wrapper setup for Wayland, so `/etc/profile` doesn't get sourced before running sway and `graphical-session.target` doesn't start (which causes any service that depends on it to fail to start, eg. redshift).

We could also use a Wayland session wrapper to import `WAYLAND_DISPLAY` into systemd user services like we import `DISPLAY` in the [xsession wrapper](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L64-L68), which would be a more general fix than https://github.com/NixOS/nixpkgs/pull/122605/files#diff-7487308814d795880e5a469294284c9bc0c2d41c901546601645a00e94236904R124-R128. @primeos.
