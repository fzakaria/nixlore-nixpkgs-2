From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar 0.9.3 looks for it's configuration in the wrong directory
Date: Tue, 29 Sep 2020 19:45:49 +0000
Message-ID: <99057.c700946131@nixpkgs.nixlore.dev>
In-Reply-To: <99057@nixpkgs.nixlore.dev>
References: <99057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99057#issuecomment-700946131
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I wouldn't have found that by myself.

This is a hard question, though. We cannot simply set `-Dsysconfdir=/etc` in `mesonFlags` because it installs a default configuration and will try to copy in `/etc/xdg/waybar`.

From my point of view, as a package manager, I'm not sure we should patch waybar to read from `/etc/xdg/waybar` because it will prevent users from accessing the default waybar configuration.

What could solve our problem is to change the config loading mechanism from just reading `<prefix>/etc/xdg/waybar` to reading *both* `<prefix>/etc/xdg/waybar` and `/etc/xdg/waybar`, the latter having a higher priority. This seems to me like a beneficial change for people outside of nix/nixos, so I'd suggest asking the waybar devs, and maybe take action once we have their responses.
