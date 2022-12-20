From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman fails to execute ps
Date: Tue, 20 Dec 2022 18:45:41 +0000
Message-ID: <206676.c1359981749@nixpkgs.nixlore.dev>
In-Reply-To: <206676@nixpkgs.nixlore.dev>
References: <206676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206676#issuecomment-1359981749
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't even reproduce as the blueman-manager UI is empty and the menus don't expand to anything when clicked. In the terminal I see this:

```
$ git checkout nixpkgs-unstable && nix-build -A blueman && ./result/bin/blueman-manager 
Already on 'nixpkgs-unstable'
Your branch is up to date with 'origin/nixpkgs-unstable'.
/nix/store/wm1da52hi10mh75d53m750bzjzwkvxvn-blueman-2.3.4
Traceback (most recent call last):
  File "/nix/store/wm1da52hi10mh75d53m750bzjzwkvxvn-blueman-2.3.4/lib/python3.10/site-packages/blueman/main/Manager.py", line 140, in on_dbus_name_appeared
    check_bluetooth_status(_("Bluetooth needs to be turned on for the device manager to function"),
  File "/nix/store/wm1da52hi10mh75d53m750bzjzwkvxvn-blueman-2.3.4/lib/python3.10/site-packages/blueman/Functions.py", line 65, in check_bluetooth_status
    if "PowerManager" not in applet.QueryPlugins():
  File "/nix/store/1psjx5nf2gglgd59cjrnqkqpxyy5qy9p-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/overrides/Gio.py", line 349, in __call__
    result = self.dbus_proxy.call_sync(self.method_name, arg_variant,
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.blueman.Applet was not provided by any .service files (2)
```
