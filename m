From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.9.3 -> 1.9.5
Date: Thu, 05 Aug 2021 19:59:27 +0000
Message-ID: <132807.c893757906@nixpkgs.nixlore.dev>
In-Reply-To: <132807@nixpkgs.nixlore.dev>
References: <132807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132807#issuecomment-893757906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132807` at e6d45db3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcloud

  2 suggestions:

- warning: unused-argument

Unused argument: `gnome`.
Near pkgs/applications/networking/pcloud/default.nix:24:30:
```
   |
24 | , alsa-lib, dbus-glib, fuse, gnome, gsettings-desktop-schemas, gtk3, libdbusmenu-gtk2, libXdamage, nss, udev
   |                              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/pcloud/default.nix:66:3:
```
   |
66 |   installPhase = ''
   |   ^
```
