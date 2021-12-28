From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Tue, 28 Dec 2021 18:11:18 +0000
Message-ID: <150398.c1002224801@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-1002224801
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this is also an issue on google-chrome-beta: (Excuse the unrelated dbus things)

```
$ google-chrome-beta
[342375:342463:1228/130139.925935:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[342375:342463:1228/130139.926512:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[342375:342463:1228/130139.927088:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
Warning: Couldn't open libvulkan.so.1
Info: Couldn't load Vulkan
    at LoadVulkan (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:135)
    at Initialize (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:139)

[342375:342399:1228/130149.208808:ERROR:chrome_browser_main_extra_parts_metrics.cc(227)] START: ReportBluetoothAvailability(). If you don't see the END: message, this is crbug.com/1216328.
[342375:342399:1228/130149.208826:ERROR:chrome_browser_main_extra_parts_metrics.cc(230)] END: ReportBluetoothAvailability()
Fontconfig error: Cannot load default config file: No such file: (null)
```

I'm not experienced at debugging this kind of thing but happy to give it a shot if there are any hints for where to get started. :)

Edit: I did confirm that `/nix/store/z4pvkf0jaz9hmi995dsiak0ayk8qw9n2-google-chrome-beta-97.0.4692.56/share/google/chrome-beta/libvulkan.so.1` exists and `ldd` paths seem valid.
