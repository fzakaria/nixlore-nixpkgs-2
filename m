From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 15:12:31 +0000
Message-ID: <222904.c1482966962@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1482966962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently by default this script must be manually invoked, which contradicts with xdg-dir specification.

It does not need to be manually invoked, it has a autostart entry so any desktop environment supporting XDG autostart will support it.

If you do not use a pre-configured desktop environment, you are responsible for building your own.

> * If "full", it either creates a service that starts during user login and calls "xdg-user-dir" script; or it should symlink "xdg-user-dir"

[`xdg-user-dir`](https://man.archlinux.org/man/xdg-user-dir.1) program reads the settings so having a service just calling does not make sense.



> If "desktop_only", same as enabled, but call with first argument set to "xDESKTOP", which causes it just create the bare minimum - the "Desktop" directory.

The way xdg-user-dirs works is that you need to set every directory (you can point it to `$HOME` if you want to disable it). And the Desktop directory is the least useful one – many modern DEs do not even have desktop.

> If "disabled", then script "xdg-user-dir" from package "xdg-user-dirs" should be renamed to something else ("xdg-user-dirs-disabled"?) and "xdg-user-dir" script should instead output a text message about this option and quit. This prevents rebuilding of xdg dirs structure in user home.

This is super ugly. If you want to disable it, you should just not install `xdg-user-dirs`. Though then you will not have XDG compliant desktop environment.
