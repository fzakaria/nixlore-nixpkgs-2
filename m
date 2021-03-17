From: "dvdhrm" <dvdhrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: support dbus-broker
Date: Wed, 17 Mar 2021 12:57:07 +0000
Message-ID: <112879.c801059561@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879#issuecomment-801059561
X-GitHub-Login: dvdhrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use GNOME, but it should no longer launch dbus manually - instead it expects systemd to have set up the socket.

On Fedora, GNOME will rely on `systemd --user` to provide a D-Bus user bus. However, this means there can only be a single user-bus per user (per definition), unlike the old session buses where a single user could have multiple of those. This is usually not an issue. But GDM might run multiple times on a single machine (due to the way that GDM tracks sessions and allows multiple parallel logins). Therefore, the gdm developers use `dbus-run-session` to spawn their own session bus for each instance of GDM and work around this limitation. This is a hacky workaround and the intention is to switch to a dynamically allocated user instead. But nobody is working on this, so it might stay that way for some time.

Long story short: GDM completely ignores the user bus and spawns its own session bus via `dbus-run-session`.
