From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Sat, 11 Dec 2021 13:22:19 +0000
Message-ID: <149539.c991642371@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-991642371
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is related to dconf: commenting out the `environment.sessionVariables.GIO_EXTRA_MODULES` line in `dconf.nix` fixes the crash, as does removing the [`programs.dconf.profiles.gdm`](https://github.com/NixOS/nixpkgs/blob/a61fb15dd8a410ad6a77f2e804d5f01d11e823b0/nixos/modules/services/x11/display-managers/gdm.nix#L248-L281) block in `gdm.nix`.

Also, the successful logs contain the lines

```
Dec 11 10:07:31 nixos /nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-wayland-session[898]: gnome-session-binary[898]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
Dec 11 10:07:31 nixos gnome-session-binary[898]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
```

while the failing logs contain

```
Dec 11 10:10:24 nixos /nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-wayland-session[959]: gnome-session-binary[959]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
Dec 11 10:10:24 nixos gnome-session-binary[959]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
```

I don't know enough about the GNOME ecosystem to know what to do with this information.
