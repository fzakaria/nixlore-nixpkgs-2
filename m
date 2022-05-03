From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: XWayland Broken
Date: Tue, 03 May 2022 07:57:09 +0000
Message-ID: <171320.c1115830289@nixpkgs.nixlore.dev>
In-Reply-To: <171320@nixpkgs.nixlore.dev>
References: <171320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171320#issuecomment-1115830289
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just upgraded to the latest version and I am not running into any issues.
> 
> Using Xwayland v22.1.0 and Sway v1.7.

This means that the problem is specific to the Plasma Desktop.

> I have a similar problem, it doesn't happen all all the time, but it's frequent.

For me, this happens every single time.

> Next time it happens, can you run `systemctl --user status plasma-ksmserver.service` and see if it's failed?

Here is the log of operations on a known-bad generation of NixOS:

```
$ systemctl --user status plasma-ksmserver.service
○ plasma-ksmserver.service - KDE Session Management Server
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-ksmserver.service; linked-runtime; vendor preset: enabled)
     Active: inactive (dead)

$ lbry 
Starting SDK
Sandbox listening on port 5278.
[48:0503/093727.686386:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[2:0503/093727.738041:ERROR:connection.cc(66)] X connection error received.
[48:0503/093727.738130:ERROR:connection.cc(66)] X connection error received.
X connection to :1 broken (explicit kill or server shutdown).

$ systemctl --user status plasma-ksmserver.service 
○ plasma-ksmserver.service - KDE Session Management Server
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-ksmserver.service; linked-runtime; vendor preset: enabled)
     Active: inactive (dead)
```

After that I killed X and tried to run the `ksmserver` service:

```
$ systemctl --user status plasma-ksmserver.service 
× plasma-ksmserver.service - KDE Session Management Server
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-ksmserver.service; linked-runtime; vendor preset: enabled)
     Active: failed (Result: core-dump) since Tue 2022-05-03 09:50:13 CEST; 8s ago
    Process: 3470 ExecStart=/nix/store/kqbqmmjx3hswywzly0m4l4nb4w4nqval-plasma-workspace-5.24.4/bin/ksmserver (code=dumped, signal=ABRT)
   Main PID: 3470 (code=dumped, signal=ABRT)
        CPU: 214ms

maj 03 09:50:12 obikawa-acer systemd[1670]: Starting KDE Session Management Server...
maj 03 09:50:13 obikawa-acer ksmserver[3470]: org.kde.kf5.ksmserver: Cannot connect to the X server
maj 03 09:50:13 obikawa-acer ksmserver[3470]: qt.qpa.xcb: could not connect to display
maj 03 09:50:13 obikawa-acer ksmserver[3470]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
maj 03 09:50:13 obikawa-acer ksmserver[3470]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix>
maj 03 09:50:13 obikawa-acer ksmserver[3470]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, min>
maj 03 09:50:13 obikawa-acer systemd-coredump[3472]: [🡕] Process 3470 (.ksmserver-wrap) of user 1000 dumped core.

[ Long Backtrace ]

maj 03 09:50:13 obikawa-acer systemd[1670]: plasma-ksmserver.service: Main process exited, code=dumped, status=6/ABRT
maj 03 09:50:13 obikawa-acer systemd[1670]: plasma-ksmserver.service: Failed with result 'core-dump'.
maj 03 09:50:13 obikawa-acer systemd[1670]: Failed to start KDE Session Management Server.
```
