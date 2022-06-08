From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jansson: 2.13.1 -> 2.14
Date: Wed, 08 Jun 2022 18:15:12 +0000
Message-ID: <176302.c1150239453@nixpkgs.nixlore.dev>
In-Reply-To: <176302@nixpkgs.nixlore.dev>
References: <176302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176302#issuecomment-1150239453
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 9ac2a6f064700a75dbd674b2706a22fe00f95c78 `jansson: 2.13.1 -> 2.14` broke `networkmanager` build in `staging`:

```
$ nix build -f. networkmanager -L
...
networkmanager> Run-time dependency libelogind found: NO (tried pkgconfig and cmake)
networkmanager> Run-time dependency libudev found: YES 250
networkmanager> Run-time dependency dbus-1 found: YES 1.14.0
networkmanager> Run-time dependency libndp found: YES 1.8
networkmanager> Run-time dependency jansson found: YES 2.14
networkmanager> Program readelf found: YES (/nix/store/c4wn7f4qbkvwpwrmpz1w9sx71fpqlhxx-binutils-2.38/bin/readelf)
networkmanager> WARNING: You should add the boolean check kwarg to the run_command call.
networkmanager>          It currently defaults to false,
networkmanager>          but it will default to true in future releases of meson.
networkmanager>          See also: https://github.com/mesonbuild/meson/issues/9300
networkmanager> meson.build:269:2: ERROR: Assert failed: Unable to determine Jansson SONAME
```
