From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Sun, 26 Sep 2021 13:47:16 +0000
Message-ID: <118650.c927309481@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-927309481
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kwayland-integration` `kwindowsystem` plugin is responsible for this (It provides `plugins/kf5/kwindowsystem/KF5WindowSystemKWaylandPlugin.so`), but just adding it to `systemPackages` doesn't help, because `kwindowsystem` is patched to be pure, and only load plugins from itself: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/development/libraries/kde-frameworks/kwindowsystem/0001-platform-plugins-path.patch#L32 (`QT_PLUGIN_PATH` is defined at build time)

We also can't just add `kwayland-integration` to its path, as this package itself depends on kwindowsystem

The only way i see here - make `kwindowsystem` plugin loading impure (by removing this patch), and rely on existing `QT_PLUGIN_PATH` being set here: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/x11/display-managers/sddm.nix#L209
