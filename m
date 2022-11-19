From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 23:46:26 +0000
Message-ID: <197188.c1320993687@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320993687
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `dbus-monitor --session` and opening a folder with 50 items in a nautilus window results in thousands (circa 4000) errors like this:
```
method call time=1668901279.916648 sender=:1.25 -> destination=org.a11y.Bus serial=120174 path=/org/a11y/bus; interface=org.a11y.Bus; member=GetAddress
error time=1668901279.916670 sender=org.freedesktop.DBus -> destination=:1.25 error_name=org.freedesktop.DBus.Error.ServiceUnknown reply_serial=120174
   string "The name org.a11y.Bus was not provided by any .service files"
```

I can see that's the error mentioned in the description of the `services.gnome.at-spi2-core.enable` option.

Here's also Bustle recording of the same thing:
[bustle recording.zip](https://github.com/NixOS/nixpkgs/files/10048155/bustle.recording.zip)
