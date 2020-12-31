From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 31 Dec 2020 20:00:28 +0000
Message-ID: <102547.c753066480@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-753066480
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this config seems to make pipewire with Gnome/x11 work just fine.

It's weird. With that config I get the notification icon and the volume overlay working but only in gdm.

Once logged in I have none and my sound doesn't work. I had no output with pavucontrol.

Maybe it's a coincidence. In my config I also had `jack.enable = true`.

pipewire
```
-- Journal begins at Mon 2020-11-23 21:17:39 EST, ends at Thu 2020-12-31 14:36:47 EST. --
déc 31 04:41:30 desktop systemd[2044]: Started Multimedia Service.
déc 31 04:41:30 desktop pipewire[2053]: Failed to receive portal pid: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get PID of name 'org.freedesktop.portal.Desktop': no such name
déc 31 04:41:30 desktop pipewire[2053]: could not make thread realtime: No such file or directory
déc 31 04:41:30 desktop pipewire-media-session[2067]: could not make thread realtime: No such file or directory
déc 31 04:41:30 desktop pipewire-media-session[2067]: can't open control for card hw:1: No such file or directory
déc 31 04:41:30 desktop pipewire-media-session[2067]: can't open control for card hw:0: No such file or directory
déc 31 04:41:30 desktop pipewire-media-session[2067]: can't open control for card hw:2: No such file or directory
déc 31 04:41:30 desktop pipewire-media-session[2067]: v4l2: Cannot open '/dev/video0': 13, Permission denied
déc 31 04:41:30 desktop pipewire-media-session[2067]: v4l2: Cannot open '/dev/video1': 13, Permission denied
déc 31 04:41:30 desktop pipewire-media-session[2067]: oFono: Register() failed: org.freedesktop.DBus.Error.ServiceUnknown
déc 31 04:41:30 desktop pipewire-media-session[2067]: RegisterApplication() failed: org.freedesktop.DBus.Error.ServiceUnknown
déc 31 04:41:30 desktop pipewire[2053]: ALSA lib seq_hw.c:466:(snd_seq_hw_open) open /dev/snd/seq failed: Permission denied
déc 31 04:41:30 desktop pipewire[2053]: open failed: Permission denied
déc 31 04:41:30 desktop pipewire[2053]: can't create node: Permission denied
déc 31 04:41:30 desktop pipewire-media-session[2067]: error id:3 seq:3 res:-13 (Permission denied): can't create node: Permission denied
déc 31 04:41:55 desktop pipewire-media-session[2067]: GetManagedObjects() failed: org.freedesktop.DBus.Error.NoReply
déc 31 04:45:00 desktop pipewire-media-session[2067]: no node found for 37
```

pipewire-pulse
```
-- Journal begins at Mon 2020-11-23 21:17:39 EST, ends at Thu 2020-12-31 14:36:47 EST. --
déc 31 04:41:30 desktop systemd[2044]: Started PipeWire PulseAudio.
déc 31 04:41:30 desktop pipewire-pulse[2052]: could not make thread realtime: No such file or directory
déc 31 04:45:00 desktop pipewire-pulse[2052]: stream 0x10cef90: error no node available
déc 31 04:45:00 desktop pipewire-pulse[2052]: pulse-server 0x10aaeb0: [Firefox] ERROR command:-1 (invalid) tag:5 error:25 (Input/output error)
déc 31 04:45:44 desktop pipewire-pulse[2052]: pulse-server 0x10d0fe0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:12 error:19 (Operation not supported)
déc 31 04:45:44 desktop pipewire-pulse[2052]: pulse-server 0x10d0fe0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:13 error:19 (Operation not supported)
déc 31 04:45:44 desktop pipewire-pulse[2052]: pulse-server 0x10d0fe0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:14 error:19 (Operation not supported)
déc 31 04:45:44 desktop pipewire-pulse[2052]: pulse-server 0x10d0fe0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:15 error:19 (Operation not supported)
```

Here's the logs when it works:

pipewire
```
-- Journal begins at Tue 2020-11-24 05:22:01 EST, ends at Thu 2020-12-31 14:36:47 EST. --
déc 30 23:54:38 desktop systemd[2037]: Started Multimedia Service.
déc 30 23:54:38 desktop pipewire[2403]: could not make thread realtime: No such file or directory
déc 30 23:54:38 desktop pipewire[2403]: Failed to receive portal pid: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get PID of name 'org.freedesktop.portal.Desktop': no such name
déc 30 23:54:38 desktop pipewire-media-session[2428]: could not make thread realtime: No such file or directory
déc 30 23:54:38 desktop pipewire-media-session[2428]: oFono: Register() failed: org.freedesktop.DBus.Error.ServiceUnknown
déc 30 23:54:38 desktop pipewire-media-session[2428]: RegisterApplication() failed: org.freedesktop.DBus.Error.ServiceUnknown
déc 30 23:54:49 desktop pipewire-media-session[2428]: GetManagedObjects() failed: org.freedesktop.DBus.Error.TimedOut
```

pipewire-pulse
```
-- Journal begins at Tue 2020-11-24 05:22:01 EST, ends at Thu 2020-12-31 14:36:47 EST. --
déc 30 23:54:35 desktop systemd[2037]: Started PipeWire PulseAudio.
déc 30 23:54:36 desktop pipewire-pulse[2209]: could not make thread realtime: No such file or directory
déc 30 23:55:02 desktop pipewire-pulse[2209]: pulse-server 0x1100df0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:12 error:19 (Operation not supported)
déc 30 23:55:02 desktop pipewire-pulse[2209]: pulse-server 0x1100df0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:13 error:19 (Operation not supported)
déc 30 23:55:02 desktop pipewire-pulse[2209]: pulse-server 0x1100df0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:14 error:19 (Operation not supported)
déc 30 23:55:02 desktop pipewire-pulse[2209]: pulse-server 0x1100df0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:15 error:19 (Operation not supported)
déc 30 23:55:02 desktop pipewire-pulse[2209]: pulse-server 0x1100df0: [Contrôle du volume PulseAudio] ERROR command:87 (EXTENSION) tag:17 error:19 (Operation not supported)
déc 30 23:55:02 desktop pipewire-pulse[2209]: Failed to mlock memory 0x7fbff6520000 32832: This is not a problem but for best performance, consider increasing RLIMIT_MEMLOCK
```
