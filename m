From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: remove broken X11 autolaunch hack
Date: Sat, 06 Nov 2021 09:00:07 +0000
Message-ID: <144790.r799429554@nixpkgs.nixlore.dev>
In-Reply-To: <144790@nixpkgs.nixlore.dev>
References: <144790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144790#pullrequestreview-799429554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks.

[`AC_PATH_XTRA`](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Services.html) will set `no_x=` when `--without-x` is not passed to `configure` script so https://github.com/freedesktop/dbus/blob/dbus-1.12.20/configure.ac#L1211 branch will be used, and later `enable_x11_autolaunch` [defaulting to auto](https://github.com/freedesktop/dbus/blob/dbus-1.12.20/configure.ac#L1195-L1196) will follow the [X setting](https://github.com/freedesktop/dbus/blob/dbus-1.12.20/configure.ac#L1222). Also confirmed this to be a no-op (mod store paths) using diffoscope.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
