From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Tue, 20 Sep 2022 23:20:58 +0000
Message-ID: <182618.c1253011659@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1253011659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran each default-installed app in the GNOME VM at [4dbbb0b](https://github.com/NixOS/nixpkgs/pull/182618/commits/4dbbb0bb0011461fb920f40c0abee168decb463d) and did not notice any issues other than:

- [ ] Clicking _Find my location_ button in Maps failed for me with
  ```
  Sep 20 20:20:24 nixos .gnome-maps-wra[3862]: Error building template class 'Gjs_LocationServiceDialog' for an instance of type 'Gjs_LocationServiceDialog': .:0:0 Invalid property: Gjs_LocationServiceDialog.type
  Sep 20 20:20:24 nixos .gnome-maps-wra[3862]: JS ERROR: TypeError: this._settingsButton is null
                                               LocationServiceDialog@resource:///org/gnome/Maps/js/locationServiceDialog.js:40:9
                                               _onGotoUserLocationActivate/<@resource:///org/gnome/Maps/js/mainWindow.js:415:30
                                               start/<@resource:///org/gnome/Maps/js/geoclue.js:71:29
                                               main@resource:///org/gnome/Maps/js/main.js:55:24
                                               @resource:///org/gnome/Maps/js/main.js:58:5
  ```
  Opened https://gitlab.gnome.org/GNOME/gnome-maps/-/issues/486.
- [x] Copying text from GTK 4 based VTE (used by GNOME Console) omits the last line if it is selected till the end of the line https://gitlab.gnome.org/GNOME/vte/-/issues/2584. We might need to roll back Console to a previous version (based on GTK 3) if it is not resolved soon.
- [x] GNOME Shell logs `JS WARNING: [resource:///org/gnome/gjs/modules/core/overrides/Gio.js 287]: Too many arguments to method Gio.AsyncInitable.init_async: expected 3, got 4` to journal frequently https://gitlab.gnome.org/GNOME/gjs/-/issues/494. Should not be an issue.
