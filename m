From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Wed, 05 Aug 2020 20:48:56 +0000
Message-ID: <94375.c669500261@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-669500261
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `~/.xinitrc` is very simple:
```
if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
  exec dbus-launch --exit-with-x11 $HOME/.xsession
else
  exec $HOME/.xsession
fi
```

The `~/.xsession` script loads the keyboard layout and Xresources, then starts the i3 window manager.

> What minimal ~/.xinitrc should work across distributions with minimal modifications?

I don't have an answer to that, and doubt there is one. People use very different X session setups.
