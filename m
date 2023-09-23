From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Sat, 23 Sep 2023 17:19:08 +0000
Message-ID: <256860.c1732368677@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732368677
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for reporting.

Unfortunately, I don't have any access to Mac computer, but I checked the code of failed test. It runs following command `gdallocationinfo  -b 1 -valonly ../gcore/data/byte.tif 0 0`.

Can you try to run this command manually on your machine to check if it really fails ?
You can do it by following these steps:

* download [byte.tif file](https://github.com/OSGeo/gdal/blob/master/autotest/gcore/data/byte.tif)

* build GDAL shell without tests
```
$ nix-shell -p "gdal.overrideAttrs (final: prev: { doInstallCheck = false; })" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz
```

* run gdallocationinfo manually
```
$ gdallocationinfo -b 1 -valonly byte.tif 0 0
107
```
