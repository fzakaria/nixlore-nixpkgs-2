From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Fri, 23 Jun 2023 17:13:39 +0000
Message-ID: <238101.c1604576093@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1604576093
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if its the same issue, but I don't have that gnome portal enabled. Here's my logs:

  Log```
❯ steam           
steam.sh[39368]: Running Steam on nixos 23.11 64-bit
steam.sh[39368]: STEAM_RUNTIME is enabled automatically
setup.sh[39447]: Steam runtime environment up-to-date!
run.sh[39459]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[39368]: Steam client's requirements are satisfied
[2023-06-23 18:08:33] Startup - updater built Jun 21 2023 21:17:38
[2023-06-23 18:08:33] Startup - Steam Client launched with: '/home/ashe/.local/share/Steam/ubuntu12_32/steam'
06/23 18:08:33 Init: Installing breakpad exception handler for appid(steam)/version(1687386907)/tid(39482)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-06-23 18:08:33] Loading cached metrics from disk (/home/ashe/.local/share/Steam/package/steam_client_metrics.bin)
[2023-06-23 18:08:33] Using the following download hosts for Public, Realm steamglobal
[2023-06-23 18:08:33] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-06-23 18:08:33] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-06-23 18:08:33] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-06-23 18:08:33] Checking for update on startup
[2023-06-23 18:08:33] Checking for available updates...
[2023-06-23 18:08:33] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2023-06-23 18:08:33] Manifest download: send request
[2023-06-23 18:08:33] Manifest download: waiting for download to finish
[2023-06-23 18:08:33] Manifest download: finished
[2023-06-23 18:08:33] Download skipped: /steam_client_ubuntu12 version 1687386907, installed version 1687386907, existing pending version 0
[2023-06-23 18:08:33] Nothing to do
[2023-06-23 18:08:33] Verifying installation...
[2023-06-23 18:08:33] Performing checksum verification of executable files
[2023-06-23 18:08:34] Verification complete

(process:39482): GLib-GObject-CRITICAL **: 18:08:34.410: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(process:39482): GLib-GObject-CRITICAL **: 18:08:34.410: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
/nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf63236b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf6321f80
GetWin32Stats: display was not open yet, good
Loaded SDL version 3.0.0-1782-g214d5daa3
GetWin32Stats: display was not open yet, good
ComputeStartupMode: found registry default startup mode: 0
Switching to desktopui, since -vgui was not specified
steamwebhelper.sh[39596]: Runtime for steamwebhelper: defaulting to /home/ashe/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[39596]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 100 milliseconds to initialize
Failed to init SteamVR because it isn't installed

(steam:39482): Gtk-WARNING **: 18:08:35.418: gtk_disable_setlocale() must be called before gtk_init()
Local Device Found
  type: 054c 0ce6
  path: sdl://1
  serial_number:  - 0
  Manufacturer: 
  Product:      DualSense Wireless Controller
  Release:      100
  Interface:    -1

!! Steam controller device opened for index 0.
local (potentially out of sync) copy of roaming config loaded - 4748 bytes.
[2023-06-23 18:08:36.370] [MANGOHUD] [info] [blacklist.cpp:59] process 'vulkandriverquery' is blacklisted in MangoHud
[2023-06-23 18:08:36.370] [MANGOHUD] [info] [blacklist.cpp:59] process 'vulkandriverquery' is blacklisted in MangoHud
ac_compute_device_uuid's output is based on invalid pci bus info.
ac_compute_device_uuid's output is based on invalid pci bus info.
[2023-06-23 18:08:36.404] [MANGOHUD] [info] [config.cpp:123] parsing config: '/home/ashe/.config/MangoHud/MangoHud.conf'
!! Controller 0 attributes:
  Type: 45
  ProductID: 3302
  Serial: DS4cb99b925440
  Capabilities: 02975bff
  Firmware Version: 305
  Firmware Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
  Bootloader Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
Loaded Config for Local Selection Path for App ID 413090, Controller 0: controller_base/bigpicture_gamepad.vdf
Loaded Config for Local Selection Path for App ID 413090, Controller 0: controller_base/bigpicture_gamepad.vdf
Loaded Config for Local Selection Path for App ID 769, Controller 0: controller_base/basicui_gamepad.vdf
Loaded Config for Last Resort Path for App ID 769, Controller 0: /home/ashe/.local/share/Steam//controller_base/basicui_gamepad.vdf
Loaded Config for Local Selection Path for App ID 413090, Controller 0: controller_base/bigpicture_gamepad.vdf
[2023-06-23 18:08:36.968] [MANGOHUD] [info] [blacklist.cpp:59] process 'vulkandriverquery' is blacklisted in MangoHud
[2023-06-23 18:08:36.968] [MANGOHUD] [info] [blacklist.cpp:59] process 'vulkandriverquery' is blacklisted in MangoHud
ac_compute_device_uuid's output is based on invalid pci bus info.
ac_compute_device_uuid's output is based on invalid pci bus info.
[2023-06-23 18:08:37.015] [MANGOHUD] [info] [config.cpp:123] parsing config: '/home/ashe/.config/MangoHud/MangoHud.conf'

(steam:39482): GLib-GObject-CRITICAL **: 18:08:37.082: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(steam:39482): GLib-GObject-CRITICAL **: 18:08:37.082: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

(steam:39482): GLib-GObject-CRITICAL **: 18:08:37.389: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(steam:39482): GLib-GObject-CRITICAL **: 18:08:37.389: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Loaded Config for Local Override Path for App ID 413080, Controller 0: /home/ashe/.local/share/Steam//controller_base/empty.vdf
Fossilize INFO: Setting autogroup scheduling.
BRefreshApplicationsInLibrary 1: 2ms
sanitize shortcut app id xdg-open: replacing 0 with 3850029430, reason: k_unAppIdInvalid
sanitize shortcut app id xdg-open: replacing 0 with 3553052455, reason: k_unAppIdInvalid
roaming config store loaded successfully - 4748 bytes.
migrating temporary roaming config store
Loaded Config for Local Override Path for App ID 413080, Controller 0: /home/ashe/.local/share/Steam//controller_base/empty.vdf

(steam:39482): GLib-GObject-CRITICAL **: 18:08:38.111: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(steam:39482): GLib-GObject-CRITICAL **: 18:08:38.111: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
System startup time: 3.82 seconds
  ```
You can find my config here: https://github.com/ashe/dotfiles.

When I try opening steam, it just endlessly sits on the 'log in screen' and no further output displays as shown below

![image](https://github.com/NixOS/nixpkgs/assets/8940077/1ae6f537-0be7-46a3-aed4-8d274caa4450)
