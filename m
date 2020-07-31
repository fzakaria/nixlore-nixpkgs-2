From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Fri, 31 Jul 2020 20:39:18 +0000
Message-ID: <94375.c667346966@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667346966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the 2 issues:

> A user dbus is never spawned and the environment variable DBUS_SESSION_BUS_ADDRESS is not set. Some programs relying on dbus fail. For example, when gpg asks for a password, pinentry has to fall back to a non X version.

I fixed that for my self with this in my `.xinitrc`:

```
if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
	eval $(dbus-launch --exit-with-session --sh-syntax)
fi
systemctl --user import-environment DISPLAY XAUTHORITY

if command -v dbus-update-activation-environment >/dev/null 2>&1; then
	dbus-update-activation-environment --all --systemd --verbose
fi
```

And only then, I had no issues at all with dbus related programs.

Besides that, I can also confirm the 2nd issue but it was harmless and unsolvable for as far as I searched.
