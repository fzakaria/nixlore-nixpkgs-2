From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: 0.4.2 -> 0.5.2
Date: Sun, 10 Oct 2021 16:49:20 +0000
Message-ID: <134155.c939514533@nixpkgs.nixlore.dev>
In-Reply-To: <134155@nixpkgs.nixlore.dev>
References: <134155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134155#issuecomment-939514533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I use
```bash
HOME=$TEMPDIR xvfb-run \
  dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
  meson test
```
as the `checkPhase`. The problem I'm stuck with is
```
Bail out! Adwaita-FATAL-CRITICAL: Couldn't read the color-scheme setting: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface ?org.freedesktop.portal.Settings? on object at path /org/freedesktop/portal/desktop
```
If you have any idea how to solve it (Maybe we need to set some `GSettings` or `dconf` key?) please let me know.
