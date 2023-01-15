From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Sun, 15 Jan 2023 17:07:02 +0000
Message-ID: <109546.c1383201991@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-1383201991
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ideally the greeter would start `systemctl start --user wayland-session.service` and then the user decides what service is an alias for wayland-session.service (or another name).
> 
> this can be made (I've had a sway setup like that on another distro)

Maybe you could elaborate a bit? I guess if one would combine this with the `.desktop` mechanism used by both `X` display managers and "agnostic" loginmanagers (like `greetd`),  would this then look like a simple wrapper script for the session that contains the `--systemctl --user start ...` stuff and is referenced in the `share/sessions/mysession.desktop`'s `Exec=sessionwrapper`?

In this way one might have the best of both worlds: adherence to existing standards but a definition method that is largely session-type agnostic. One could probably even decouple the display manager from the session better, so it's unimportant whether a `wayland` compositor is started from an X-DM (e.g. `lightdm`) or vice versa? (Though probably one would need to handle running/stopping Xorg (which traditionally runs as root) before getting into the user sesion handling.)
