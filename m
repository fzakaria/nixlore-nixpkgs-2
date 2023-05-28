From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_accountsservice:_22.08.8_=E2=86=92_23.13.9?=
Date: Sun, 28 May 2023 14:09:25 +0000
Message-ID: <234592.c1566152751@nixpkgs.nixlore.dev>
In-Reply-To: <234592@nixpkgs.nixlore.dev>
References: <234592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234592#issuecomment-1566152751
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>* Okay I never touch this package before, hopefully I am not breaking stuff.

Thanks for doing such comprehensive review.

> I don't think we run tests right now.

Yeah, does not look like it.

The daemon tests appear to be [completely new](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/103).

> - [x] [`user: Add helper to allow overriding the root directory`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/952105f3d9580ba1e7a28907769a9cf575ce0c48) `meson.build`
> - [x] [`main: Use new overridable USERDIR`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/6618e08bd6468c5197f5336fdfea7b87c6c570b4)
> - [x] [`main: Use new overridable ICONDIR`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/1adecd296f8ef0f2e79c7ed3c4c76b18677828ae)
> - [x] [`main: Use new overridable sysconfdir`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a1a4ca85f8b3318b276de1387c077b2131dbe8cf)

These appear to have been added for tests.

> - [x] [`user: Add "Languages" user property`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/881e0ea74414d0b5442400e339bd23abf3313e4e)
>   - Currently handle `user_set_languages` the same way as `user_set_language`

That appears to mutate `/var/lib/AccountsService/users/` so no problems for us.

> - [ ] [`Add lightdm autologin support`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/68e8a5d3d57344e893becdd80a4ead48438717e8) `meson.build`
>  - Not sure if anything needs to be done here

~~Lightdm config is always immutable, just like the GDM one, so this will not be able to save anything. Also it probably tries to look for the configs in `${gdm}/etc` so reading does not work either.~~ Looks like toggling *Automatic login* in *Users* panel of GNOME Control Center will owerwrite the `/etc/gdm/custom.conf` symlink pointing to `/etc/static/gdm/custom.conf` 🙀

Apparently, it tries to read `autologin-user` in `Seat:*` section but `lightdm.nix` stores it in `SeatDefaults` section.

> I imagine CVE-2012-6655 should only affects user that enabled `users.mutableUsers`

`mutableUsers` are on by default so it would probably affect many users. However, we do not consider a crypted password to be sensitive data – people are encouraged to store that in their publically accessible repos with NixOS configuration.
