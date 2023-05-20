From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: Do not force Qt apps to Adwaita
Date: Sat, 20 May 2023 13:54:28 +0000
Message-ID: <210077.c1555916684@nixpkgs.nixlore.dev>
In-Reply-To: <210077@nixpkgs.nixlore.dev>
References: <210077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210077#issuecomment-1555916684
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue is that some Qt 6 apps do not display anything – GNOME Shell only shows a completely transparent window.

Noticed with #232527 in Wayland session (tried with https://github.com/NixOS/nixpkgs/pull/232527 as well), nothing in the console. It works fine with `qt.enable = false`. On X11 it is only transparent sometimes but it still has broken titlebar:

![Caesium on X11 with broken titlebar](https://github.com/NixOS/nixpkgs/assets/705123/424f2c16-2317-4e33-98bb-1ded8181e50f)

Weirdly, at least one Qt 6 app (`qalculate-qt`) works (with complains):

```
qt.core.plugin.loader: In /nix/store/lmd3dhjhgh1r0dl26xp8vqaqdz783hxs-qgnomeplatform-0.8.4/lib/qt-5.15.9/plugins/platformthemes/libqgnomeplatformtheme.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
qt.dbus.integration: Could not connect "org.freedesktop.IBus" to globalEngineChanged(QString)
qt.core.plugin.loader: In /nix/store/vmahwgvx9v7p0acn8fxlxqhdss9k8iv9-adwaita-qt-1.4.1/lib/qt-5.15.9/plugins/styles/adwaita.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
```
