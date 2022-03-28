From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Mon, 28 Mar 2022 16:12:33 +0000
Message-ID: <160343.c1080844334@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1080844334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More breakage:

- [ ] missing background in dark mode ([fix](https://github.com/NixOS/nixpkgs/pull/166096), and [more](https://github.com/NixOS/nixpkgs/pull/166094))
- [ ] GNOME Control Center: Clicking providers in Online Accounts panel does not do anything, “Failed to create foreign window for XID 0” in journal (XOrg session) https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1651
- [x] ~~Geary unable to log in into GMail account “.goa-daemon-wra[147520]: secret_password_lookup_sync() returned NULL” logged in journal~~ Looks like it was just expired credentials.

After `pkill goa; pkill geary` and starting Geary

```
Mar 28 18:10:59 theo dbus-daemon[142805]: [session uid=1000 pid=142805] Activating service name='org.gnome.OnlineAccounts' requested by ':1.326' (uid=1000 pid=156010 comm="/nix/store/fbzijxyh53ln7pyz07shva9hlffi0wmv-geary-" label="kernel")
Mar 28 18:10:59 theo .goa-daemon-wra[156023]: goa-daemon version 3.43.1 starting
Mar 28 18:10:59 theo dbus-daemon[142805]: [session uid=1000 pid=142805] Activating service name='org.gnome.Identity' requested by ':1.327' (uid=1000 pid=156023 comm="/nix/store/kmd8sbyf79c4a2p6jfgn1njbwiqjjk0q-gnome-" label="kernel")
Mar 28 18:10:59 theo dbus-daemon[142805]: [session uid=1000 pid=142805] Successfully activated service 'org.gnome.OnlineAccounts'
Mar 28 18:10:59 theo dbus-daemon[142805]: [session uid=1000 pid=142805] Successfully activated service 'org.gnome.Identity'
Mar 28 18:10:59 theo org.gnome.Geary[156010]: *[wrn] 18:10:59.0309 Gtk:Negative content height -1 (allocation 1, extents 1x1) while allocating gadget (node entry, owner GtkSearchEntry)
Mar 28 18:11:00 theo .goa-daemon-wra[156023]: secret_password_lookup_sync() returned NULL
Mar 28 18:11:00 theo .goa-daemon-wra[156023]: /org/gnome/OnlineAccounts/Accounts/account_1555078073_0: Setting AttentionNeeded to TRUE because EnsureCredentials() failed with: No credentials found in the keyring (goa-error-quark, 4)
Mar 28 18:11:01 theo .goa-daemon-wra[156023]: secret_password_lookup_sync() returned NULL
Mar 28 18:11:03 theo .goa-daemon-wra[156023]: secret_password_lookup_sync() returned NULL
Mar 28 18:11:03 theo .goa-daemon-wra[156023]: secret_password_lookup_sync() returned NULL
```
