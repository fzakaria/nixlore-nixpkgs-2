From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Sun, 15 Jan 2023 20:14:31 +0000
Message-ID: <109546.c1383241030@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-1383241030
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ideally the greeter would start `systemctl start --user wayland-session.service` and then the user decides what service is an alias for wayland-session.service (or another name).
> > this can be made (I've had a sway setup like that on another distro)
> 
> Maybe you could elaborate a bit? I guess if one would combine this with the `.desktop` mechanism used by both `X` display managers and "agnostic" loginmanagers (like `greetd`), would this then look like a simple wrapper script for the session that contains the `--systemctl --user start ...` stuff and is referenced in the `share/sessions/mysession.desktop`'s `Exec=sessionwrapper`?
> 
> In this way one might have the best of both worlds: adherence to existing standards but a definition method that is largely session-type agnostic. One could probably even decouple the display manager from the session better, so it's unimportant whether a `wayland` compositor is started from an X-DM (e.g. `lightdm`) or vice versa? (Though probably one would need to handle running/stopping Xorg (which traditionally runs as root) before getting into the user sesion handling.)

Yep! I think that's what @gdamjan was saying. I was actually looking into this a bit earlier today and the [systemd special unit docs](https://www.man7.org/linux/man-pages/man7/systemd.special.7.html) recommend that you create a service that `BindsTo=graphical-session.target`, instead of starting/stopping `graphical-session.target` manually.

I think instead of making `wayland-session.service` an alias though, it might be helpful to have more specific targets (eg. `sway-session.service`, `i3-session.service`, `gnome-session.service`, ...) that either bind to a `wayland-session.target` or `xsession.target`. That way, if you have multiple DEs installed, you can scope services to only start on specific DEs.
