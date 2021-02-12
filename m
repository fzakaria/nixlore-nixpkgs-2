From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: support dbus-broker
Date: Fri, 12 Feb 2021 10:47:49 +0000
Message-ID: <112879.c778121639@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879#issuecomment-778121639
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A concern with I'd have to be concerned with is that `dbus-broker` doesn't have apparmor support https://github.com/bus1/dbus-broker/issues/169.
Also, gdm has secret dependencies on `dbus-run-session` https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/90#note_776136 as there is no `dbus-run-session` equivalent https://github.com/bus1/dbus-broker/issues/145.
So certain dbus utilities might need to be split from dbus and installed, as this change would make everything from `dbus` not it `environment.systemPackages`. It would be a good idea to maybe also hardcode those.
