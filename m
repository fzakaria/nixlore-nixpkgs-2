From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 12:21:31 +0000
Message-ID: <160923.c3728691664@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3728691664
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as evidenced by the fact that they don't inherit `PATH` in the first place

That's a wrong premise, they don't inherit any environment variables out of the box only because they tecnhically can't. They have to be fed via D-Bus API at which point the `dbus-update-activation-environment`/`systemctl --user import-environment` user decides which environment variables will be synchronized.

For instance, Plasma seem to sync all the environment with a few exceptions: https://invent.kde.org/plasma/plasma-workspace/-/blob/e949a81dbda07ecbdf6b73877b7e4066ce70adf0/startkde/startplasma.cpp#L520

And that has sense, arbitrary apps launched via systemd should have the same environment as if they were launched without systemd to behave the same. I believe GNOME does something similar. And hand-crafted WM-based environments better to do that too.
