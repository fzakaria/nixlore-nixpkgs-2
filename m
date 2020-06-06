From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 08:28:22 +0000
Message-ID: <89528.c640012239@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640012239
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sway recommendation is to just run sway from the terminal after login - that's how I do it at least.

I was able to workaround the environment issue by doing `systemctl --user import-environment` (but this is a kludge I think and shouldn't be necessary). But unfortunately it's now crashing and I'm not sure why:

```
Jun 06 09:25:15 thor systemd[1210]: Started Multimedia Service.
Jun 06 09:25:15 thor pipewire[4626]: [W][000000037.737658][connection.c:313 prepare_packet()] old version detected
Jun 06 09:25:15 thor pipewire[4626]: [W][000000037.737711][connection.c:313 prepare_packet()] old version detected
Jun 06 09:25:15 thor pipewire[4626]: [W][000000037.737959][connection.c:313 prepare_packet()] old version detected
Jun 06 09:25:15 thor pipewire[4626]: [W][000000037.738191][connection.c:313 prepare_packet()] old version detected
Jun 06 09:25:16 thor pipewire[4626]: [W][000000037.960958][module-protocol-native.c:964 on_before_hook()] client 0x223aee0: could not flush: Broken pipe
Jun 06 09:25:16 thor systemd-coredump[4634]: Process 4603 (.xdg-desktop-po) of user 1000 dumped core.
Jun 06 09:25:16 thor pipewire[4626]: [E][000000038.089767][bluez5-dbus.c:2003 get_managed_objects_reply()] GetManagedObjects() failed: org.freedesktop.DBus.Error.ServiceUnknown
```
