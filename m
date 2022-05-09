From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Mon, 09 May 2022 12:17:54 +0000
Message-ID: <172138.c1121024931@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121024931
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds correctly and it starts, but it has some issues, the icons aren't loading properly:
```
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.820: Error loading theme icon 'media-playback-pause' for stock: Icon 'media-playback-pause' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.821: Error loading theme icon 'list-remove' for stock: Icon 'list-remove' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.821: Error loading theme icon 'document-properties' for stock: Icon 'document-properties' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.825: Error loading theme icon 'system-run' for stock: Icon 'system-run' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.825: Error loading theme icon 'go-down' for stock: Icon 'go-down' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.826: Error loading theme icon 'go-up' for stock: Icon 'go-up' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.826: Error loading theme icon 'media-playback-pause' for stock: Icon 'media-playback-pause' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.827: Error loading theme icon 'view-refresh' for stock: Icon 'view-refresh' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.828: Error loading theme icon 'dialog-error' for stock: Icon 'dialog-error' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.829: Error loading theme icon 'system-run' for stock: Icon 'system-run' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.830: Error loading theme icon 'go-down' for stock: Icon 'go-down' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.830: Error loading theme icon 'go-up' for stock: Icon 'go-up' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.831: Error loading theme icon 'media-playback-pause' for stock: Icon 'media-playback-pause' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.832: Error loading theme icon 'view-refresh' for stock: Icon 'view-refresh' not present in theme Adwaita
(transmission-gtk:64552): Gtk-WARNING **: 22:11:44.833: Error loading theme icon 'dialog-error' for stock: Icon 'dialog-error' not present in theme Adwaita
```
but I think the bigger problem is that the gtk UI is not what macOS users would want anyway, this is the comparison of the transmission gtk build (left) and the transmission macOS build (right):
https://user-images.githubusercontent.com/33242106/167407624-839b2553-e017-4395-992d-e036938a50be.png
Note that even if the icons were loading properly, the chrome and the UI elements don't match. In particular the menu items are attached on the window like they usually are on linux and windows, instead of on the menu bar at the top of the screen like it usually is on mac.
