From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: 2.1.4 -> 2.2.1
Date: Sun, 04 Jul 2021 16:33:59 +0000
Message-ID: <128108.c873622254@nixpkgs.nixlore.dev>
In-Reply-To: <128108@nixpkgs.nixlore.dev>
References: <128108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128108#issuecomment-873622254
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now getting this when connecting to a Bluetooth device with `blueman-manager` on 21.05:

```
Jul 04 13:28:29 hp gnome-shell[3724]: Traceback (most recent call last):
Jul 04 13:28:29 hp gnome-shell[3724]:   File "/nix/store/2fgjcf8qcj5vhamcj1v8n73mrp1nwya9-blueman-2.2.1/lib/python3.8/site-packages/blueman/gui/DeviceList.py", line 148, in _on_device_property_changed
Jul 04 13:28:29 hp gnome-shell[3724]:     self.row_update_event(tree_iter, key, value)
Jul 04 13:28:29 hp gnome-shell[3724]:   File "/nix/store/2fgjcf8qcj5vhamcj1v8n73mrp1nwya9-blueman-2.2.1/lib/python3.8/site-packages/blueman/gui/manager/ManagerDeviceList.py", line 397, in row_update_event
Jul 04 13:28:29 hp gnome-shell[3724]:     self._monitor_power_levels(tree_iter, self.get(tree_iter, "device")["device"])
Jul 04 13:28:29 hp gnome-shell[3724]:   File "/nix/store/2fgjcf8qcj5vhamcj1v8n73mrp1nwya9-blueman-2.2.1/lib/python3.8/site-packages/blueman/gui/manager/ManagerDeviceList.py", line 343, in _monitor_power_levels
Jul 04 13:28:29 hp gnome-shell[3724]:     self._update_power_levels(tree_iter, device, cinfo)
Jul 04 13:28:29 hp gnome-shell[3724]:   File "/nix/store/2fgjcf8qcj5vhamcj1v8n73mrp1nwya9-blueman-2.2.1/lib/python3.8/site-packages/blueman/gui/manager/ManagerDeviceList.py", line 438, in _update_power_levels
Jul 04 13:28:29 hp gnome-shell[3724]:     icon = GdkPixbuf.Pixbuf.new_from_file_at_scale(os.path.join(PIXMAP_PATH, icon_name), w, h, True)
Jul 04 13:28:29 hp gnome-shell[3724]: gi.repository.GLib.Error: g-file-error-quark: Failed to open file “/nix/store/2fgjcf8qcj5vhamcj1v8n73mrp1nwya9-blueman-2.2.1/share/blueman/pixmaps/blueman-lq-150.png”: No such file or directory (4)
```

Doesn't block the connection or anything, but only the orange bar appears (that is, the green and blue bars don't show up).

Edit: https://github.com/blueman-project/blueman/issues/531#issuecomment-873623925
