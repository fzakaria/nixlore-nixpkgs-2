From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 25 Oct 2021 19:50:17 +0000
Message-ID: <142882.c951254543@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-951254543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan that looks like wayland session. At least I do not see any X mentions, maybe the logs start too late.

`journalctl` is weird that it cuts the logs sometimes. I usually manage to get around it using `--since` argument with a value preceding the boot (e.g. `journalctl -xa --since -3d`).

@rambip The failing condition check just shows something up the chain set `XDG_SESSION_TYPE` different than `wayland`:

https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/41.0/data/org.gnome.Shell%40wayland.service.in#L23

I do not see the debug messages in your log. Maybe you need to reboot?
