From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 03:35:14 +0000
Message-ID: <100120.rc503021757@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502991456@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502991456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503021757
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +    patchShebangs ./build-aux/meson/postinstall.py
> +  '';
> +
> +  # Polkit rules aren't installed and we need them to authorize users via polkit
> +  # we refer to this file in the corresponding nixos module
> +  postInstall = ''
> +    mkdir ${placeholder "out"}/share/polkit-1/rules/
> +    cp ../data/polkit/cpupower-gui.rules ${placeholder "out"}/share/polkit-1/rules

Puzzled... Got the same error again but now the pkla is in place. It was working a minute ago...
I'm going to give this a rest and try again tomorrow. The error is a bit cryptic as well:
```
Traceback (most recent call last):
  File "/nix/store/bz7r7v2plyahszyydb6kilnjp9n60n7r-cpupower-gui-0.8.0/share/cpupower-gui/cpupower_gui/window.py", line 205, in on_apply_clicked
    if HELPER.isauthorized():
  File "/nix/store/8zik6jm24nv53khsfkj50fy0a2ffs1mc-python3.7-dbus-python-1.2.12/lib/python3.7/site-packages/dbus/proxies.py", line 147, in __call__
    **keywords)
  File "/nix/store/8zik6jm24nv53khsfkj50fy0a2ffs1mc-python3.7-dbus-python-1.2.12/lib/python3.7/site-packages/dbus/connection.py", line 653, in call_blocking
    message, timeout)
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name :1.3551 was not provided by any .service files
```
