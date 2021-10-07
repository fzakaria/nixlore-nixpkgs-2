From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Thu, 07 Oct 2021 20:16:05 +0000
Message-ID: <140513.c938123335@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-938123335
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I am relatively new to Pantheon packaging and cannot find out the real issue so far. And sadly, while I am using Pantheon daily I cannot reproduce this issue (both on my physical machine and on QEMU via `nixos-rebuild build-vm`) and I think [related NixOS test](https://github.com/NixOS/nixpkgs/runs/3751164653) should fail if this is 100% reproducible as it contains a check [in logging in](https://github.com/NixOS/nixpkgs/blob/ea4524e6cc7761c3cc271233fa97b5e7473f760a/nixos/tests/pantheon.nix#L27-L39).
> 
> I currently have no idea besides trying to reproduce the issue in elementary OS 6 (to make sure this is not upstream issue) and try to use a different version of mutter and gnome-settings-daemon (to make sure this is not caused by 3.38 binding generation like #139404, to be honest I am not sure if this is really related in this case though), apologize for that.

I've set up a vmware guest using the latest elementary image and haven't been able to reproduce the issue on my end from that image. I'd like to offer to pair on this if that would be helpful. I don't have the experience with desktop managers (much less the pantheon stack) to be able to debug this. I haven't been able to get anything more helpful out of my efforts than the output from `sudo lightdm --debug` which emits:

```
[+0.00s] DEBUG: Logging to /var/log/lightdm/lightdm.log
[+0.00s] DEBUG: Starting Light Display Manager 1.30.0, UID=0 PID=2858
[+0.00s] DEBUG: Loading configuration dirs from /run/current-system/sw/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /nix/var/nix/profiles/default/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /etc/profiles/per-user/root/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /root/.nix-profile/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /var/lib/flatpak/exports/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /root/.local/share/flatpak/exports/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /nix/store/46d2jykf65h0160zj8xs3bqb9fl368n8-desktops/share/lightdm/lightdm.conf.d
[+0.00s] DEBUG: Loading configuration dirs from /run/current-system/sw/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration dirs from /nix/var/nix/profiles/default/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration dirs from /etc/profiles/per-user/root/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration dirs from /root/.nix-profile/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration dirs from /var/lib/flatpak/exports/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration dirs from /root/.local/share/flatpak/exports/etc/xdg/lightdm/lightdm.conf.d
[+0.01s] DEBUG: Loading configuration from /etc/lightdm/lightdm.conf
[+0.01s] DEBUG: Registered seat module local
[+0.01s] DEBUG: Registered seat module xremote
[+0.01s] DEBUG: Using D-Bus name org.freedesktop.DisplayManager
[+0.01s] DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
[+0.01s] DEBUG: Monitoring logind for seats
[+0.01s] DEBUG: New seat added from logind: seat0
[+0.02s] DEBUG: Seat seat0: Loading properties from config section Seat:*
[+0.02s] DEBUG: Seat seat0: Starting
[+0.02s] DEBUG: Seat seat0: Creating greeter session
[+0.02s] DEBUG: Seat seat0: Creating display server of type x
[+0.02s] DEBUG: Using VT 7
[+0.02s] DEBUG: Seat seat0: Starting local X display on VT 7
[+0.02s] DEBUG: XServer 0: Logging to /var/log/lightdm/x-0.log
[+0.02s] DEBUG: XServer 0: Writing X server authority to /var/run/lightdm/root/:0
[+0.02s] DEBUG: XServer 0: Launching X Server
[+0.02s] DEBUG: Launching process 2864: /nix/store/kgpkj2smry8vbqh0958h2gjndc9dmbrz-xserver-wrapper :0 -seat seat0 -auth /var/run/lightdm/root/:0 -nolisten tcp vt7 -novtswitch
[+0.02s] DEBUG: XServer 0: Waiting for ready signal from X server :0
[+0.02s] DEBUG: Acquired bus name org.freedesktop.DisplayManager
[+0.02s] DEBUG: Registering seat with bus path /org/freedesktop/DisplayManager/Seat0
[+0.03s] DEBUG: Loading users from org.freedesktop.Accounts
[+0.03s] DEBUG: User /org/freedesktop/Accounts/User1000 added
[+0.10s] DEBUG: Seat seat0 changes active session to c3
[+0.30s] DEBUG: Got signal 10 from process 2864
[+0.30s] DEBUG: XServer 0: Got signal from X server :0
[+0.30s] DEBUG: XServer 0: Connecting to XServer :0
[+0.31s] DEBUG: Seat seat0: Display server ready, starting session authentication
[+0.31s] DEBUG: Session pid=2886: Started with service 'lightdm-greeter', username 'lightdm'
[+0.33s] DEBUG: Session pid=2886: Authentication complete with return value 0: Success
[+0.33s] DEBUG: Seat seat0: Session authenticated, running command
[+0.33s] DEBUG: Session pid=2886: Running command /nix/store/f0czljq917ym7zl347w17qmghpd1ka2j-elementary-greeter-6.0.1/bin/io.elementary.greeter
[+0.33s] DEBUG: Creating shared data directory /var/lib/lightdm-data/lightdm
[+0.33s] DEBUG: Session pid=2886: Logging to /var/log/lightdm/seat0-greeter.log
[+0.34s] DEBUG: Activating VT 7
[+0.61s] DEBUG: Greeter connected version=1.30.0 api=1 resettable=false
[+1.04s] DEBUG: Greeter start authentication for davidlewis
[+1.04s] DEBUG: Session pid=2988: Started with service 'lightdm', username 'davidlewis'
[+1.07s] DEBUG: Session pid=2988: Got 1 message(s) from PAM
[+1.07s] DEBUG: Prompt greeter with 1 message(s)
[+2.17s] DEBUG: Greeter closed communication channel
[+2.17s] DEBUG: Session pid=2886: Exited with return value 1
[+2.17s] DEBUG: Seat seat0: Session stopped
[+2.17s] DEBUG: Seat seat0: Stopping; failed to start a greeter
[+2.17s] DEBUG: Seat seat0: Stopping
[+2.17s] DEBUG: Seat seat0: Stopping display server
[+2.17s] DEBUG: Sending signal 15 to process 2864
[+2.17s] DEBUG: Seat seat0: Stopping session
[+2.17s] DEBUG: Session pid=2988: Sending SIGTERM
[+2.17s] DEBUG: Session pid=2988: Terminated with signal 15
[+2.18s] DEBUG: Session: Failed during authentication
[+2.18s] DEBUG: Seat seat0: Session stopped
[+2.21s] DEBUG: Process 2864 exited with return value 0
[+2.21s] DEBUG: XServer 0: X server stopped
[+2.21s] DEBUG: Releasing VT 7
[+2.21s] DEBUG: XServer 0: Removing X server authority /var/run/lightdm/root/:0
[+2.21s] DEBUG: Seat seat0: Display server stopped
[+2.21s] DEBUG: Seat seat0: Stopped
[+2.21s] DEBUG: Required seat has stopped
[+2.21s] DEBUG: Stopping display manager
[+2.21s] DEBUG: Display manager stopped
[+2.21s] DEBUG: Stopping daemon
[+2.21s] DEBUG: Exiting with return value 1
```

These two lines seem significant, but I'm not sure how to continue investigating:

> [+1.07s] DEBUG: Session pid=2988: Got 1 message(s) from PAM

> [+2.18s] DEBUG: Session: Failed during authentication
