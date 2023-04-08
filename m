From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pipewire: 0.3.67 -> 0.3.68
Date: Sat, 08 Apr 2023 21:20:37 +0000
Message-ID: <225022.c1500979846@nixpkgs.nixlore.dev>
In-Reply-To: <225022@nixpkgs.nixlore.dev>
References: <225022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225022#issuecomment-1500979846
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to staging-next@<https://github.com/NixOS/nixpkgs/commit/df6db8c5b0b94b85e578d05b37e5bf3b24555638> I have a similar problem.

(First boot was from a bit of an older commit on `nixos-unstable`, second is `staging-next`)
```console
~ 
❯ journalctl --user -u pipewire
-- Boot 37153458cbfc4a4989c03da1f68f5dce --
Apr 08 12:25:33 matthew-desktop systemd[3836]: Started PipeWire Multimedia Service.
Apr 08 12:25:33 matthew-desktop pipewire[4119]: mod.rt: Can't find org.freedesktop.portal.Desktop. Is xdg-desktop-portal running?
Apr 08 12:25:33 matthew-desktop pipewire[4119]: mod.rt: found session bus but no portal
Apr 08 15:11:48 matthew-desktop pipewire[4119]: mod.x11-bell: X11 I/O error handler called on display :0
Apr 08 15:11:48 matthew-desktop pipewire[4119]: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
Apr 08 15:11:48 matthew-desktop systemd[3836]: Stopping PipeWire Multimedia Service...
Apr 08 15:11:48 matthew-desktop systemd[3836]: Stopped PipeWire Multimedia Service.
-- Boot 722e685613304d56a5297a44000b58b4 --
Apr 08 15:12:43 matthew-desktop systemd[4154]: Started PipeWire Multimedia Service.
Apr 08 15:12:43 matthew-desktop pipewire[4565]: mod.rt: Can't find org.freedesktop.portal.Desktop. Is xdg-desktop-portal running?
Apr 08 15:12:43 matthew-desktop pipewire[4565]: mod.rt: found session bus but no portal
Apr 08 15:14:16 matthew-desktop pipewire[4565]: mod.x11-bell: canberra context open error: Not available
```
Both `pipewire.service` and `pipewire.socket` are still active, but GNOME does not have any sound devices listed, nor any volume sliders available.  (Not sure if it is relevant, but `wireplumber.service` is also running without any errors.
```console
~ 
❯ systemctl status pipewire.service --user
● pipewire.service - PipeWire Multimedia Service
     Loaded: loaded (/etc/systemd/user/pipewire.service; linked-runtime; preset: enabled)
    Drop-In: /nix/store/ry1y5axlgf3zw3b5946gq7khq76ka5wm-user-units/pipewire.service.d
             └─overrides.conf
     Active: active (running) since Sat 2023-04-08 15:12:43 MDT; 5min ago
TriggeredBy: ● pipewire.socket
   Main PID: 4565 (pipewire)
      Tasks: 3 (limit: 154422)
     Memory: 5.1M
        CPU: 35ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/session.slice/pipewire.service
             └─4565 /nix/store/w1144s3zx8saplrl74sapxjkrg2qc65d-pipewire-0.3.68/bin/pipewire

Apr 08 15:12:43 matthew-desktop systemd[4154]: Started PipeWire Multimedia Service.
Apr 08 15:12:43 matthew-desktop pipewire[4565]: mod.rt: Can't find org.freedesktop.portal.Desktop. Is xdg-desktop-portal running?
Apr 08 15:12:43 matthew-desktop pipewire[4565]: mod.rt: found session bus but no portal
Apr 08 15:14:16 matthew-desktop pipewire[4565]: mod.x11-bell: canberra context open error: Not available
Apr 08 15:17:47 matthew-desktop pipewire[4565]: mod.x11-bell: canberra context open error: Not available

~ 
❯ systemctl status pipewire.socket --user 
● pipewire.socket - PipeWire Multimedia System Socket
     Loaded: loaded (/etc/systemd/user/pipewire.socket; enabled; preset: enabled)
    Drop-In: /nix/store/ry1y5axlgf3zw3b5946gq7khq76ka5wm-user-units/pipewire.socket.d
             └─overrides.conf
     Active: active (running) since Sat 2023-04-08 15:12:41 MDT; 5min ago
   Triggers: ● pipewire.service
     Listen: /run/user/1000/pipewire-0 (Stream)
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/pipewire.socket

Apr 08 15:12:41 matthew-desktop systemd[4154]: Listening on PipeWire Multimedia System Socket.
```
--

Edit: In my logs I also noticed an error related to `pipewire-pulse`.  `pipewire-pulse.service: Failed at step EXEC spawning /nix/store/1zgm25mdmrx02h7kv6qyn7kdligmfgg7-pipewire-0.3.68-pulse/bin/pipewire-pulse: No such file or directory`

Looking at the previous version of pipewire-pulse, you will see a binary named `pipewire-pulse` in the bin directory.
```console
~ 
❯ ll /nix/store/r6icyp6vrl2awsnzh983ilw729yqs7pq-pipewire-0.3.67-pulse/bin/                          
total 20K
20K -r-xr-xr-x 5 root root 17K Dec 31  1969 pipewire-pulse
```
But when I look at the new version, you will see that pipewire-pulse file is symlinked to pipewire in the bin directory.
```console
~ 
❯ ll /nix/store/1zgm25mdmrx02h7kv6qyn7kdligmfgg7-pipewire-0.3.68-pulse/bin/                                                                  
total 4.0K
4.0K lrwxrwxrwx 6 root root 8 Dec 31  1969 pipewire-pulse -> pipewire
```
I'm unsure if this is directly related to any of the other problems, but something I thought I should point out.
