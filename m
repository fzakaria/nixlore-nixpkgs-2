From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Tue, 20 Dec 2022 03:28:27 +0000
Message-ID: <206630.c1358790932@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1358790932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nextcloud-client is starting it:

```
dez 19 23:17:02 watchmen nextcloud[2357]: qt.qpa.xcb: could not connect to display
dez 19 23:17:02 watchmen nextcloud[2357]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
dez 19 23:17:02 watchmen nextcloud[2357]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
dez 19 23:17:02 watchmen nextcloud[2357]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
dez 19 23:17:02 watchmen dbus-daemon[2170]: [session uid=1000 pid=2170] Activating via systemd: service name='org.freedesktop.portal.Desktop' unit='xdg-desktop-portal.service' requested by ':1.14' (uid=1000 pid=2357 comm="/nix/store/5ld7kpm43hpyraaqlp95nz88bc7rm0fq-nextcl" label="kernel")
dez 19 23:17:02 watchmen systemd[2161]: Starting Portal service...
```

Perhaps this is too soon:

https://github.com/nix-community/home-manager/blob/e7eba9cc46547ae86642ad3c6a9a4fb22c07bc26/modules/services/nextcloud-client.nix#L39
