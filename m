From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Sun, 10 Oct 2021 13:20:31 +0000
Message-ID: <140430.c939481360@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-939481360
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe neither Rygel or Geoclue modify the config.

I agree that [`/etc`](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch03s07.html) is the domain of the system administrator and services should not modify it. When a daemon needs to change the data, it should be considered a state and it should probably go to [`/var/lib`](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s08.html).

I think this is best done upstream so we should convince Elementary to change `sysconfdir` to `localstatedir`. (We would still need a patch adding `localstatedir_install` but that is something we need to resolve in Meson.)

It is also concerning that `share/dbus-1/system-services/org.pantheon.ParentalControls.service` sets the `User` to `root` (perhaps this is done to be able to edit the file). systemd supports [`StateDirectory`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=), which allows it to write to `/var/lib` using unprivileged user. Or does it needs root for connecting to system bus?
