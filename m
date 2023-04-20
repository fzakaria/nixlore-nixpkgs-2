From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Thu, 20 Apr 2023 17:32:27 +0000
Message-ID: <226355.c1516700774@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1516700774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I should have realized that the crash was caused by assertion rather than accessing an invalid value, so valgrind does not help us:

```python
Apr 20 13:59:58 canaan gdm-launch-environment][20811]: GLib-GObject: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Apr 20 13:59:58 canaan systemd-logind[841]: Session c2 logged out. Waiting for processes to exit.
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832== Process terminating with default action of signal 1 (SIGHUP)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    at 0x4E74D8D: syscall (in /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4B5690E: g_cond_wait (in /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0.7600.1)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4AC701A: g_async_queue_pop_intern_unlocked (in /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0.7600.1)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4B29CD1: g_thread_pool_spawn_thread (in /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0.7600.1)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4B2968C: g_thread_proxy (in /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0.7600.1)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4DFAE23: start_thread (in /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6)
Apr 20 13:59:58 canaan /nix/store/wdgnyi2bp4kg4f253jwiv45kij17wpng-gdm-44.0/libexec/gdm-wayland-session[20832]: ==20832==    by 0x4E7C8D3: clone (in /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6)
```

This on the other hand is helpful – GNOME Boxes will try to inhibit computer from sleeping when downloading ISOs, which explains the mystery why gnome-session is involved:

```
Apr 20 13:38:59 canaan .gnome-boxes-wr[11317]: Calling org.gnome.SessionManager.Inhibit failed: GDBus.Error:org.gnome.SessionManager.GeneralError: Invalid inhibit flags
```

Could you run `dbus-monitor --session` before the crash and log the output?

> **Warning** The output can contain **sensitive information** like GNOME Online Accounts pulling **secrets** from GNOME Keyring, GNOME Shell getting **browser history** from search provider or **calendar and contact data** from Evolution Data Server so please **clean it up before posting**.

For me it gives something the following:

```raku
method call time=1682009570.124797 sender=:1.1289 (Boxes) -> destination=:1.15 (SessionManager) serial=47 path=/org/gnome/SessionManager; interface=org.gnome.SessionManager; member=Inhibit
   string "org.gnome.Boxes"
   uint32 62914568
   string "Downloading media"
   uint32 32633
signal time=1682009570.125688 sender=:1.15 (SessionManager) -> destination=(null destination) serial=9479 path=/org/gnome/SessionManager; interface=org.gnome.SessionManager; member=InhibitorAdded
   object path "/org/gnome/SessionManager/Inhibitor49"
method call time=1682009570.127396 sender=:1.15 (SessionManager) -> destination=:1.135 (Shell) serial=9480 path=/org/gnome/Mutter/IdleMonitor/Core; interface=org.gnome.Mutter.IdleMonitor; member=RemoveWatch
   uint32 52
method return time=1682009570.127412 sender=:1.15 (SessionManager) -> destination=:1.1289 (Boxes) serial=9481 reply_serial=47
   uint32 208489001
method call time=1682009570.127419 sender=:1.15 (SessionManager) -> destination=org.freedesktop.DBus serial=9482 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0=':1.1289 (Boxes)'"
method return time=1682009570.127424 sender=org.freedesktop.DBus -> destination=:1.15 (SessionManager) serial=5835 reply_serial=9482
method call time=1682009570.127427 sender=:1.15 (SessionManager) -> destination=org.freedesktop.DBus serial=9483 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=GetNameOwner
   string ":1.1289"
method return time=1682009570.127431 sender=org.freedesktop.DBus -> destination=:1.15 (SessionManager) serial=5836 reply_serial=9483
   string ":1.1289"
signal time=1682009570.130163 sender=:1.15 (SessionManager) -> destination=(null destination) serial=9484 path=/org/gnome/SessionManager; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged
   string "org.gnome.SessionManager"
   array [
      dict entry(
         string "InhibitedActions"
         variant             uint32 32633
      )
   ]
   array [
   ]
method call time=1682009570.130301 sender=:1.135 (Shell) -> destination=:1.15 (SessionManager) serial=26408 path=/org/gnome/SessionManager; interface=org.gnome.SessionManager; member=IsInhibited
   uint32 16
method call time=1682009570.130314 sender=:1.135 (Shell) -> destination=org.freedesktop.DBus serial=26409 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=RemoveMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0=':1.15'"
method return time=1682009570.130319 sender=org.freedesktop.DBus -> destination=:1.135 (Shell) serial=6277 reply_serial=26409
method return time=1682009570.130640 sender=:1.15 (SessionManager) -> destination=:1.135 (Shell) serial=9485 reply_serial=26408
   boolean true
method call time=1682009570.131262 sender=:1.63 (SettingsDaemonPower) -> destination=:1.135 (Shell) serial=163 path=/org/gnome/Mutter/DisplayConfig; interface=org.freedesktop.DBus.Properties; member=Set
   string "org.gnome.Mutter.DisplayConfig"
   string "PowerSaveMode"
   variant       int32 0
method call time=1682009570.131276 sender=:1.63 (SettingsDaemonPower) -> destination=:1.135 (Shell) serial=164 path=/org/gnome/Mutter/IdleMonitor/Core; interface=org.gnome.Mutter.IdleMonitor; member=RemoveWatch
   uint32 59
method call time=1682009570.131556 sender=:1.1289 (Boxes) -> destination=ca.desrt.dconf serial=48 path=/ca/desrt/dconf/Writer/user; interface=ca.desrt.dconf.Writer; member=Change
   array of bytes [ # /org/gnome/boxes/window-size
      2f 6f 72 67 2f 67 6e 6f 6d 65 2f 62 6f 78 65 73 2f 77 69 6e 64 6f 77 2d
      73 69 7a 65 00 00 00 00 00 04 00 00 f0 02 00 00 00 61 69 00 1d 2d
   ]
method return time=1682009570.133795 sender=:1.31 (ca.desrt.dconf) -> destination=:1.1289 (Boxes) serial=341 reply_serial=48
   string ":1.31:user:212"
method call time=1682009570.134108 sender=:1.1289 (Boxes) -> destination=ca.desrt.dconf serial=49 path=/ca/desrt/dconf/Writer/user; interface=ca.desrt.dconf.Writer; member=Change
   array of bytes [ # /org/gnome/boxes/window-position
      2f 6f 72 67 2f 67 6e 6f 6d 65 2f 62 6f 78 65 73 2f 77 69 6e 64 6f 77 2d
      70 6f 73 69 74 69 6f 6e 00 00 00 00 00 00 00 00 b4 07 00 00 a2 00 00 00
      00 61 69 00 21 35
   ]
method return time=1682009570.135858 sender=:1.31 (ca.desrt.dconf) -> destination=:1.1289 (Boxes) serial=342 reply_serial=49
   string ":1.31:user:213"
signal time=1682009570.148343 sender=:1.135 (Shell) -> destination=(null destination) serial=26410 path=/org/gnome/Shell/Introspect; interface=org.gnome.Shell.Introspect; member=WindowsChanged
method return time=1682009570.149543 sender=:1.135 (Shell) -> destination=:1.63 (SettingsDaemonPower) serial=26411 reply_serial=163
method call time=1682009570.149847 sender=:1.135 (Shell) -> destination=org.freedesktop.DBus serial=26412 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=RemoveMatch
   string "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0=':1.63'"
method return time=1682009570.149858 sender=org.freedesktop.DBus -> destination=:1.135 (Shell) serial=6278 reply_serial=26412
method call time=1682009570.154107 sender=:1.1289 (Boxes) -> destination=ca.desrt.dconf serial=50 path=/ca/desrt/dconf/Writer/user; interface=ca.desrt.dconf.Writer; member=Change
   array of bytes [ # /org/gnome/boxes/window-maximized
      2f 6f 72 67 2f 67 6e 6f 6d 65 2f 62 6f 78 65 73 2f 77 69 6e 64 6f 77 2d
      6d 61 78 69 6d 69 7a 65 64 00 00 00 00 00 00 00 00 00 62 00 22 2d
   ]
method return time=1682009570.155593 sender=:1.31 (ca.desrt.dconf) -> destination=:1.1289 (Boxes) serial=343 reply_serial=50
   string ":1.31:user:214"
```

I annotated the senders/destinations and arrays of bytes.
