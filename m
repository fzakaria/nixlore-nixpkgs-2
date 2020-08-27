From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyChromecast: 6.0.0 -> 7.1.0
Date: Thu, 27 Aug 2020 00:09:01 +0000
Message-ID: <92502.c681186484@nixpkgs.nixlore.dev>
In-Reply-To: <92502@nixpkgs.nixlore.dev>
References: <92502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92502#issuecomment-681186484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how i feel about reverting this, there's a few other packages which use it

```
pkgs/servers/home-assistant/component-packages.nix
110:    "cast" = ps: with ps; [ aiohttp-cors hass-nabucasa PyChromecast zeroconf];

pkgs/development/python-modules/pychromecast/default.nix
4:  pname = "PyChromecast";

pkgs/top-level/python-packages.nix
1227:  PyChromecast = callPackage ../development/python-modules/pychromecast { };

pkgs/applications/audio/sublime-music/default.nix
45:   ++ lib.optional chromecastSupport PyChromecast

pkgs/applications/video/gnomecast/default.nix
15:    PyChromecast bottle pycaption paste html5lib pygobject3 dbus-python

pkgs/applications/video/catt/default.nix
3:, PyChromecast
19:    youtube-dl PyChromecast click ifaddr requests
```
