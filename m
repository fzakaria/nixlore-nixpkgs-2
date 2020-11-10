From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 15:35:59 +0000
Message-ID: <103309.c724780840@nixpkgs.nixlore.dev>
In-Reply-To: <103309@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#issuecomment-724780840
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently, libvirt checks for the presence of dbus/dubs.h (`  if cc.has_type(type, dependencies: dbus_dep, prefix: '#include <dbus/dbus.h>')`) while our dbus pkg-config points at /nix/store/zsrmm38z5jjyrzdza3ww4k6lb7pvahl9-dbus-1.12.16-dev/include with
```
$ ls /nix/store/zsrmm38z5jjyrzdza3ww4k6lb7pvahl9-dbus-1.12.16-dev/include
dbus-1.0 
```
so maybe our dbus package needs ajustments too
