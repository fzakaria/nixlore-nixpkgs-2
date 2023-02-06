From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Mon, 06 Feb 2023 01:55:40 +0000
Message-ID: <214284.c1418380999@nixpkgs.nixlore.dev>
In-Reply-To: <214284@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#issuecomment-1418380999
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raw testing results follows. I haven't investigated anything, just ran the things as-is on top of current `nixos-unstable` (0591d6b57bfeb55dfeec99a671843337bc2c3323), will look into the issue(s) after.

### Works

 - alligator
 - angelfish
 - audiotube
 - calindori
 - kalk
 - kasts
 - kclock
 - keysmith
 - koko
 - krecorder
 - ktrip [launches, can't trivially test]
 - neochat [launches, logging-in is a pain]
 - plasma-phonebook
 - plasma-dialer [launches, don't have a phone line setup]
 - plasmatube
 - spacebar [launches, no sms setup]
 - tokodon

### Issues

#### kweather

~~Needed to delete my config to get something in the window... Once done, I can't add a city.~~

```
qrc:/qml/ForecastContainerPage.qml:37: TypeError: Value is null and could not be converted to an object
```

~~Also it seems there's an implicit new dependency (maybe related)~~

```
qrc:/qml/DynamicForecastPage.qml:585:17: Type SunriseCard unavailable
qrc:/qml/SunriseCard.qml:15:1: module "org.kde.kholidays" is not installed
```

**EDIT**: Turns out issues may be caused by *something already broken* in the integration or the package, as it is already broken in the current version, and this current "broken" version works just fine within Plasma Mobile when launched from krunner (thus inheriting loads of environmental pollution from Plasma Mobile).
