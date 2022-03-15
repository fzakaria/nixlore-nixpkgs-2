From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Tue, 15 Mar 2022 20:05:52 +0000
Message-ID: <164157.c1068418187@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1068418187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looking at the [source code](https://gitlab.gnome.org/search?search=ENABLE_DBUS&group_id=8&project_id=1542&scope=&search_code=true&snippets=false&repository_ref=main&nav_source=navbar), I really would not worry about that.
> 
> [https://github.com/freedesktop/dbus/blob/master/dbus/dbus-sysdeps-unix.c#L235](https://github.com/freedesktop/dbus/blob/master/dbus/dbus-sysdeps-unix.c?rgh-link-date=2022-03-15T18%3A22%3A02Z#L235)

The project used dbus implementation from glib’s gio library (gdbus), not libdbus.

> `evince-scan.c:(.text.startup+0x50): undefined reference to `ev_media_player_keys_get_type'`

Yeah, that is another evidence that the configuration without dbus support is untested, this line should be conditional:

https://gitlab.gnome.org/GNOME/evince/-/blob/41.4/help/reference/shell/evince.types#L4

However, the [upcoming GNOME 42](https://github.com/NixOS/nixpkgs/pull/160343) will use a [different documentation generator](https://gitlab.gnome.org/GNOME/evince/-/commit/b6237a2b2ed4f65bd4c70667b75837cf41ec787f) that is not affected by this.
